//
//  WaypointSession.swift
//  Biblewaypoint — V3 guided conversational flow
//

import Foundation
import Observation
import SwiftData

@Observable
@MainActor
final class WaypointSession {

    /// “Prepared for you” card tap: loading → ready content; dismiss returns to home.
    enum AmbientExperienceSheetState: Equatable {
        case loading
        case ready(ExperienceModel)
    }

    var liquidState: LiquidAppState = .idle
    var draftInput: String = ""
    var showClarification: Bool = false
    var clarificationQuestion: String = ""
    var pendingClarificationInput: String = ""
    var showFavorites: Bool = false
    var showSettings: Bool = false
    var showReadMode: Bool = false
    var showCrisisAlert: Bool = false

    // Dynamic home (V3)
    var homeOpeningTitle: String = "What are you going through?"
    var homeSubtitle: String = "Share what's on your heart"
    var suggestionChips: [String] = GuidanceService.defaultChips
    var isLoadingHomeContent: Bool = false
    var ambientCards: [AmbientCard] = []

    /// When set, shows the ambient-card experience in a sheet (home stays visible underneath).
    var ambientExperienceSheet: AmbientExperienceSheetState? = nil

    /// When set, presents Novel Mode full-screen for the given gospel story.
    var activeGospelStory: GospelStory? = nil

    /// Deck cards built by SessionCurator for the home carousel.
    var momentCards: [MomentCard] = []

    /// Multi-turn prelude before full experience (max 2 follow-ups).
    var preExperienceTurn: Int = 0
    var preludePrompt: String = ""
    var combinedPreludeContext: String = ""

    func resetPrelude() {
        preExperienceTurn = 0
        preludePrompt = ""
        combinedPreludeContext = ""
    }

    /// Loads FM opening line + chips. Safe to call on each idle entry.
    func loadHomePersonalization(
        profile: WaypointUserProfile?,
        preferences: UserPreferences?,
        lastMoment: MomentRecord?,
        momentCount: Int
    ) async {
        let intent = HomeContextInference.inferredIntentForDeck(profile: profile, lastMoment: lastMoment)
        let context = ContextBuilder.build(
            profile: profile,
            preferences: preferences,
            lastMoment: lastMoment,
            sessionMomentCount: momentCount,
            userInput: "",
            inferredIntent: intent
        )
        guard GuidanceService.isModelAvailable() else {
            homeOpeningTitle = "What's on your heart today?"
            suggestionChips = GuidanceService.defaultChips
            return
        }
        // Curator runs synchronously — no FM needed, uses profile data directly
        ambientCards = SessionCurator.curate(context: context)
        momentCards = MomentDeckCurator.curate(context: context)

        isLoadingHomeContent = true
        defer { isLoadingHomeContent = false }
        do {
            async let opening = GuidanceService.generateHomeOpening(context: context)
            async let chips = GuidanceService.generateHomeChips(context: context)
            let (op, ch) = try await (opening, chips)
            homeOpeningTitle = op
            suggestionChips = ch
        } catch {
            homeOpeningTitle = "What's stirring in you today?"
            suggestionChips = GuidanceService.defaultChips
        }
    }

    func shouldShowClarification(for input: String, intentResult: IntentClassifier.Result) -> Bool {
        let words = input.trimmingCharacters(in: .whitespacesAndNewlines)
            .split { $0.isWhitespace || $0.isNewline }
        // Only clarify on truly minimal one-word input with no detectable intent
        guard words.count <= 1 else { return false }
        return intentResult.intent == .unknown
    }

    func shouldOfferPrelude(turn: Int, input: String, intentResult: IntentClassifier.Result) -> Bool {
        guard turn < 2 else { return false }
        let words = input.trimmingCharacters(in: .whitespacesAndNewlines)
            .split { $0.isWhitespace || $0.isNewline }
        // Only offer a follow-up for very short input with unknown intent
        guard words.count <= 2 else { return false }
        return intentResult.intent == .unknown
    }

    /// Called when the user types in the composer while viewing an experience.
    /// Passes the current experience as context so the response builds on it.
    func submitContinuation(
        rawInput: String,
        currentExperience: ExperienceModel,
        profile: WaypointUserProfile?,
        preferences: UserPreferences,
        modelContext: ModelContext,
        lastMoment: MomentRecord?,
        momentCount: Int
    ) {
        let trimmed = rawInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        if CrisisGate.isCrisis(trimmed) { showCrisisAlert = true; return }

        startExperiencePipeline(
            userInput: trimmed,
            priorExperience: currentExperience,
            profile: profile,
            preferences: preferences,
            modelContext: modelContext,
            lastMoment: lastMoment,
            momentCount: momentCount
        )
    }

    /// Called when the user taps an ambient card. Skips all clarification and prelude
    /// checks — the card's intent is already known, go straight to the experience.
    func submitCard(
        card: AmbientCard,
        profile: WaypointUserProfile?,
        preferences: UserPreferences,
        modelContext: ModelContext,
        lastMoment: MomentRecord?,
        momentCount: Int
    ) {
        resetPrelude()
        startExperiencePipeline(
            userInput: card.experiencePrompt,
            ambientCard: card,
            presentation: .ambientSheet,
            profile: profile,
            preferences: preferences,
            modelContext: modelContext,
            lastMoment: lastMoment,
            momentCount: momentCount
        )
    }

    func submit(
        rawInput: String,
        profile: WaypointUserProfile?,
        preferences: UserPreferences,
        modelContext: ModelContext,
        lastMoment: MomentRecord?,
        momentCount: Int,
        skipClarification: Bool = false
    ) {
        let trimmed = rawInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        if CrisisGate.isCrisis(trimmed) {
            showCrisisAlert = true
            return
        }

        let intentResult = IntentClassifier.classify(trimmed)
        let context = ContextBuilder.build(
            profile: profile,
            preferences: preferences,
            lastMoment: lastMoment,
            sessionMomentCount: momentCount,
            userInput: trimmed,
            inferredIntent: intentResult.intent
        )

        if !skipClarification, shouldShowClarification(for: trimmed, intentResult: intentResult) {
            pendingClarificationInput = trimmed
            Task { @MainActor in
                await prepareClarificationQuestion(context: context)
            }
            return
        }

        if shouldOfferPrelude(turn: preExperienceTurn, input: trimmed, intentResult: intentResult) {
            Task { @MainActor in
                await runPrelude(userInput: trimmed, context: context)
            }
            return
        }

        let combined = mergePreludeIfNeeded(trimmed)
        resetPrelude()
        startExperiencePipeline(
            userInput: combined,
            profile: profile,
            preferences: preferences,
            modelContext: modelContext,
            lastMoment: lastMoment,
            momentCount: momentCount
        )
    }

    private func prepareClarificationQuestion(context: ContextObject) async {
        let q: String
        if GuidanceService.isModelAvailable() {
            do {
                q = try await GuidanceService.generateClarificationQuestion(
                    userInput: pendingClarificationInput,
                    context: context
                )
            } catch {
                q = "What feels heaviest about this for you right now?"
            }
        } else {
            q = "What feels heaviest about this for you right now?"
        }
        clarificationQuestion = q
        showClarification = true
    }

    private func mergePreludeIfNeeded(_ trimmed: String) -> String {
        if combinedPreludeContext.isEmpty { return trimmed }
        return "\(combinedPreludeContext)\n\n\(trimmed)"
    }

    private func runPrelude(userInput: String, context: ContextObject) async {
        preExperienceTurn += 1
        combinedPreludeContext = combinedPreludeContext.isEmpty ? userInput : "\(combinedPreludeContext)\n\(userInput)"
        if GuidanceService.isModelAvailable() {
            do {
                let q = try await GuidanceService.generateFollowUpPrompt(context: context)
                preludePrompt = q
            } catch {
                preludePrompt = "Can you say a little more about what you're carrying?"
            }
        } else {
            preludePrompt = "Can you say a little more about what you're carrying?"
        }
        liquidState = .homePrelude(turn: preExperienceTurn, prompt: preludePrompt)
    }

    func continueFromPrelude(
        rawInput: String,
        profile: WaypointUserProfile?,
        preferences: UserPreferences,
        modelContext: ModelContext,
        lastMoment: MomentRecord?,
        momentCount: Int
    ) {
        let trimmed = rawInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let merged = mergePreludeIfNeeded(trimmed)
        liquidState = .idle
        preludePrompt = ""
        preExperienceTurn = 0
        combinedPreludeContext = ""
        startExperiencePipeline(
            userInput: merged,
            profile: profile,
            preferences: preferences,
            modelContext: modelContext,
            lastMoment: lastMoment,
            momentCount: momentCount
        )
    }

    func applyClarification(
        additionalText: String,
        profile: WaypointUserProfile?,
        preferences: UserPreferences,
        modelContext: ModelContext,
        lastMoment: MomentRecord?,
        momentCount: Int
    ) {
        showClarification = false
        let base = pendingClarificationInput
        pendingClarificationInput = ""
        let combined = additionalText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            ? base
            : "\(base) — \(additionalText.trimmingCharacters(in: .whitespacesAndNewlines))"
        startExperiencePipeline(
            userInput: combined,
            profile: profile,
            preferences: preferences,
            modelContext: modelContext,
            lastMoment: lastMoment,
            momentCount: momentCount
        )
    }

    func skipClarificationDismiss() {
        showClarification = false
        pendingClarificationInput = ""
    }

    private enum ExperiencePresentation: Equatable {
        case inline
        case ambientSheet
    }

    private func startExperiencePipeline(
        userInput: String,
        ambientCard: AmbientCard? = nil,
        priorExperience: ExperienceModel? = nil,
        presentation: ExperiencePresentation = .inline,
        profile: WaypointUserProfile?,
        preferences: UserPreferences,
        modelContext: ModelContext,
        lastMoment: MomentRecord?,
        momentCount: Int
    ) {
        let intentResult = IntentClassifier.classify(userInput)
        var context = ContextBuilder.build(
            profile: profile,
            preferences: preferences,
            lastMoment: lastMoment,
            sessionMomentCount: momentCount,
            userInput: userInput,
            inferredIntent: intentResult.intent
        )
        if let prior = priorExperience {
            context.priorReflection = prior.reflection
            context.priorScripture = prior.scriptureReference
        }

        switch presentation {
        case .inline:
            liquidState = .generating(.understanding)
        case .ambientSheet:
            ambientExperienceSheet = .loading
        }

        let presentationMode = presentation
        Task { @MainActor in
            let model = await ExperienceComposer.composeExperienceV3(
                userInput: userInput,
                context: context,
                intent: intentResult.intent,
                preferences: preferences,
                ambientCard: ambientCard
            )
            await MainActor.run {
                self.draftInput = ""
                switch presentationMode {
                case .inline:
                    self.liquidState = .experience(model)
                case .ambientSheet:
                    if self.ambientExperienceSheet != nil {
                        self.ambientExperienceSheet = .ready(model)
                    }
                }
                self.persistMoment(
                    userInput: userInput,
                    experience: model,
                    intent: intentResult.intent,
                    profile: profile,
                    modelContext: modelContext
                )
            }
        }
    }

    private func persistMoment(
        userInput: String,
        experience: ExperienceModel,
        intent: WaypointIntent,
        profile: WaypointUserProfile?,
        modelContext: ModelContext
    ) {
        let title = userInput.count > 34 ? String(userInput.prefix(31)) + "…" : userInput
        let preview = String(experience.scriptureText.prefix(80)) + (experience.scriptureText.count > 80 ? "…" : "")
        let record = MomentRecord(title: title, previewText: preview, userInputText: userInput)
        modelContext.insert(record)
        if let profile {
            TraitEvolution.recordMoment(profile: profile, intent: intent)
        }
    }

    func resetToIdle() {
        liquidState = .idle
        draftInput = ""
        resetPrelude()
        ambientExperienceSheet = nil
    }

    func dismissAmbientExperienceSheet() {
        ambientExperienceSheet = nil
    }
}
