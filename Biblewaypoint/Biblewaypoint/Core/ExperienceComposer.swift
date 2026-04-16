//
//  ExperienceComposer.swift
//

import Foundation
import FoundationModels

enum ExperienceComposer {

    /// Combines inferred intent with onboarding motivations for scripture pools.
    static func prayerTypeKeyForExperience(
        intent: WaypointIntent,
        context: ContextObject,
        userInput: String
    ) -> String {
        let combined = (context.motivation + context.emotionalTopics).joined(separator: " ").lowercased()
        let u = userInput.lowercased()
        if combined.contains("grief") || combined.contains("loss") || u.contains("grief") {
            return PrayerType.Emotional.griefAndLoss
        }
        if combined.contains("peace") || combined.contains("comfort") || u.contains("peace") {
            return "Peace"
        }
        if combined.contains("gratitude") || combined.contains("thankful") {
            return PrayerType.Emotional.gratitudeAndJoy
        }
        return intent.prayerTypeKey
    }

    static func scripturePassage(
        userInput: String,
        prayerTypeKey: String,
        anchoredReference: String? = nil
    ) -> (reference: String, verse: String, key: String) {
        if let anchor = anchoredReference?.trimmingCharacters(in: .whitespacesAndNewlines), !anchor.isEmpty {
            let verse = VerseSnippets.text(for: anchor)
            if !verse.hasPrefix("Open your Bible") {
                return (anchor, verse, prayerTypeKey)
            }
        }
        let ranked = ScriptureRetrieval.rankedPassages(
            userInput: userInput,
            prayerTypeKey: prayerTypeKey,
            maxCount: 1,
            preferPrayerPsalms: true
        )
        if let first = ranked.first {
            return (first.reference, first.text, prayerTypeKey)
        }
        let ref = ScriptureReference(
            reference: "Matthew 11:28",
            book: "Matthew",
            chapter: 11,
            verseStart: 28
        )
        var verse = VerseSnippets.text(for: ref.reference)
        if verse.hasPrefix("Open your Bible") { verse = VerseSnippets.text(for: "Matthew 11:28") }
        return (ref.reference, verse, prayerTypeKey)
    }

    /// Maps free text to a prayer-type key (legacy).
    static func prayerTypeKey(for userInput: String) -> String {
        let t = userInput.lowercased()
        if t.contains("peace") || t.contains("calm") { return "Peace" }
        if t.contains("fear") || t.contains("afraid") || t.contains("anxious") || t.contains("anxiety") {
            return PrayerType.Emotional.anxietyAndFear
        }
        if t.contains("direction") || t.contains("guidance") || t.contains("decision") {
            return "Guidance"
        }
        if t.contains("overwhelm") || t.contains("pile") || t.contains("heavy") || t.contains("struggling") {
            return PrayerType.Emotional.stressAndOverwhelm
        }
        if t.contains("grief") || t.contains("loss") { return PrayerType.Emotional.griefAndLoss }
        return PrayerType.Emotional.stressAndOverwhelm
    }

    /// Deterministic experience for history replay and FM-offline fallback.
    static func composeLocally(
        userInput: String,
        includePrayer: Bool,
        ambientCard: AmbientCard? = nil
    ) -> ExperienceModel {
        let intent = IntentClassifier.classify(userInput).intent
        let emptyContext = ContextBuilder.build(
            profile: nil,
            preferences: nil,
            lastMoment: nil,
            sessionMomentCount: 0,
            userInput: userInput,
            inferredIntent: intent
        )
        let key = prayerTypeKeyForExperience(intent: intent, context: emptyContext, userInput: userInput)
        let parts = scripturePassage(
            userInput: userInput,
            prayerTypeKey: key,
            anchoredReference: ambientCard?.anchoredScriptureReference
        )
        let prayer: String
        if includePrayer, let body = ambientCard?.traditionalPrayerFullText?.trimmingCharacters(in: .whitespacesAndNewlines), !body.isEmpty {
            prayer = body
        } else {
            prayer = includePrayer ? defaultPrayerText : ""
        }
        if let card = ambientCard {
            return experienceModelFromAmbientCard(
                card,
                scriptureReference: parts.reference,
                scriptureText: parts.verse,
                prayer: prayer,
                actionStep: defaultActionStep
            )
        }
        return ExperienceModel(
            reflection: reflectionLine(for: userInput, key: parts.key),
            scriptureText: parts.verse,
            scriptureReference: parts.reference,
            prayer: prayer,
            actionStep: defaultActionStep
        )
    }

    /// Full V3 async pipeline (FM + local scripture).
    /// When `ambientCard` is set (home “Prepared for you” tap), scripture and/or prayer align with that card.
    /// `onStage` is invoked at real phase boundaries: context+intent already fixed by caller → understanding → local retrieval → composing (FM).
    static func composeExperienceV3(
        userInput: String,
        context: ContextObject,
        intent: WaypointIntent,
        preferences: UserPreferences,
        ambientCard: AmbientCard? = nil,
        onStage: ((GenerationStage) async -> Void)? = nil
    ) async -> ExperienceModel {
        await onStage?(.understanding)

        let prayerKey = prayerTypeKeyForExperience(intent: intent, context: context, userInput: userInput)
        let anchor = ambientCard?.anchoredScriptureReference

        await onStage?(.retrieving)
        let parts = scripturePassage(userInput: userInput, prayerTypeKey: prayerKey, anchoredReference: anchor)

        guard GuidanceService.isModelAvailable() else {
            await onStage?(.composing)
            return composeLocally(userInput: userInput, includePrayer: preferences.includePrayer, ambientCard: ambientCard)
        }

        await onStage?(.composing)

        if let card = ambientCard {
            var prayer: String = ""
            if preferences.includePrayer {
                if let body = card.traditionalPrayerFullText?.trimmingCharacters(in: .whitespacesAndNewlines), !body.isEmpty {
                    prayer = body
                } else {
                    do {
                        prayer = try await GuidanceService.generatePrayer(
                            userInput: userInput,
                            reflection: card.title,
                            context: context,
                            translation: preferences.translation
                        )
                    } catch {
                        prayer = preferences.includePrayer ? defaultPrayerText : ""
                    }
                }
            }
            var actionStep = defaultActionStep
            do {
                actionStep = try await GuidanceService.generateActionStep(
                    userInput: userInput,
                    intent: intent,
                    reflectionSummary: card.title
                )
            } catch {
                actionStep = defaultActionStep
            }
            return experienceModelFromAmbientCard(
                card,
                scriptureReference: parts.reference,
                scriptureText: parts.verse,
                prayer: prayer,
                actionStep: actionStep
            )
        }

        let isContinuation = context.priorReflection != nil

        var reflection: String
        do {
            reflection = isContinuation
                ? try await GuidanceService.generateContinuationReflection(userInput: userInput, verseReference: parts.reference, versePreview: parts.verse, context: context, intent: intent)
                : try await GuidanceService.generateReflection(userInput: userInput, verseReference: parts.reference, versePreview: parts.verse, context: context, intent: intent)
        } catch {
            reflection = reflectionLine(for: userInput, key: parts.key)
        }

        var prayer: String = ""
        if preferences.includePrayer {
            do {
                prayer = try await GuidanceService.generatePrayer(
                    userInput: userInput,
                    reflection: reflection,
                    context: context,
                    translation: preferences.translation
                )
            } catch {
                prayer = preferences.includePrayer ? defaultPrayerText : ""
            }
        }

        var actionStep = defaultActionStep
        do {
            actionStep = try await GuidanceService.generateActionStep(
                userInput: userInput,
                intent: intent,
                reflectionSummary: reflection
            )
        } catch {
            actionStep = defaultActionStep
        }

        return ExperienceModel(
            reflection: reflection,
            scriptureText: parts.verse,
            scriptureReference: parts.reference,
            prayer: prayer,
            actionStep: actionStep
        )
    }

    /// Legacy single-call guidance (unused by V3 main path).
    static func composeAsync(userInput: String, includePrayer: Bool) async -> ExperienceModel {
        let intent = IntentClassifier.classify(userInput).intent
        let emptyContext = ContextBuilder.build(
            profile: nil,
            preferences: nil,
            lastMoment: nil,
            sessionMomentCount: 0,
            userInput: userInput,
            inferredIntent: intent
        )
        return await composeExperienceV3(
            userInput: userInput,
            context: emptyContext,
            intent: intent,
            preferences: UserPreferences()
        )
    }

    private static let defaultActionStep = "Choose one small step you can take today with God."
    private static let defaultPrayerText = "Lord, meet me in this moment and quiet my heart. Help me receive what you have for me today."

    /// Curated “Prepared for you” layout: card title + tagline, then scripture (no generic reflection line).
    private static func experienceModelFromAmbientCard(
        _ card: AmbientCard,
        scriptureReference: String,
        scriptureText: String,
        prayer: String,
        actionStep: String
    ) -> ExperienceModel {
        var blocks: [ExperienceBlock] = [
            .headline(card.title),
        ]
        let sub = card.subtitle.trimmingCharacters(in: .whitespacesAndNewlines)
        if !sub.isEmpty {
            blocks.append(.tagline(sub))
        }
        blocks.append(.verse(reference: scriptureReference, text: scriptureText))
        if !prayer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            blocks.append(.prayer(prayer))
        }
        blocks.append(.nextAction(actionStep))
        return ExperienceModel(blocks: blocks)
    }

    private static func offlineAcknowledgment(userInput: String, intent: WaypointIntent) -> String {
        let short = userInput.trimmingCharacters(in: .whitespacesAndNewlines)
        if short.isEmpty {
            return "I'm here with you. Let's take a breath together."
        }
        return "Thanks for sharing that. \(intent.displayLabel) is a lot to carry — let's look for something grounding."
    }

    private static func reflectionLine(for userInput: String, key: String) -> String {
        if key == PrayerType.Emotional.stressAndOverwhelm || userInput.lowercased().contains("overwhelm") {
            return "That feeling of everything piling up… it's heavy."
        }
        if key == PrayerType.Emotional.anxietyAndFear {
            return "When worry runs ahead of you, you don't have to carry it alone."
        }
        if key == "Guidance" {
            return "When the path feels unclear, wisdom starts with pausing with God."
        }
        if key == "Peace" {
            return "Peace is something God invites you into—not something you have to earn alone."
        }
        return "God hears what's on your heart right now."
    }
}
