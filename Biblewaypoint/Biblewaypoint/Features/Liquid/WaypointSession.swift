//
//  WaypointSession.swift
//  Biblewaypoint
//

import Foundation
import Observation
import SwiftData

@Observable
final class WaypointSession {
    var liquidState: LiquidAppState = .idle
    var draftInput: String = ""
    var showClarification: Bool = false
    var showHistory: Bool = false
    var showSettings: Bool = false
    var showReadMode: Bool = false
    var showCrisisAlert: Bool = false
    var pendingInputAfterClarification: String = ""

    func shouldShowClarification() -> Bool {
        Double.random(in: 0...1) > 0.65
    }

    func submit(
        rawInput: String,
        preferences: UserPreferences,
        modelContext: ModelContext,
        skipClarification: Bool = false
    ) {
        let trimmed = rawInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        if CrisisGate.isCrisis(trimmed) {
            showCrisisAlert = true
            return
        }

        if !skipClarification, shouldShowClarification() {
            pendingInputAfterClarification = trimmed
            showClarification = true
            return
        }

        liquidState = .generating
        Task { @MainActor in
            let model = await ExperienceComposer.composeAsync(
                userInput: trimmed,
                includePrayer: preferences.includePrayer
            )
            liquidState = .experience(model)
            draftInput = ""
            persistMoment(userInput: trimmed, experience: model, modelContext: modelContext)
        }
    }

    func applyClarification(
        choice: String,
        preferences: UserPreferences,
        modelContext: ModelContext
    ) {
        showClarification = false
        let combined = "\(pendingInputAfterClarification) (\(choice))"
        pendingInputAfterClarification = ""
        liquidState = .generating
        Task { @MainActor in
            let model = await ExperienceComposer.composeAsync(
                userInput: combined,
                includePrayer: preferences.includePrayer
            )
            liquidState = .experience(model)
            persistMoment(userInput: combined, experience: model, modelContext: modelContext)
        }
    }

    private func persistMoment(userInput: String, experience: ExperienceModel, modelContext: ModelContext) {
        let title = userInput.count > 34 ? String(userInput.prefix(31)) + "…" : userInput
        let preview = String(experience.scriptureText.prefix(80)) + (experience.scriptureText.count > 80 ? "…" : "")
        let record = MomentRecord(title: title, previewText: preview, userInputText: userInput)
        modelContext.insert(record)
    }

    func resetToIdle() {
        liquidState = .idle
        draftInput = ""
    }
}
