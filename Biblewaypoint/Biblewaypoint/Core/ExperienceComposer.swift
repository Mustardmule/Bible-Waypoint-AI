//
//  ExperienceComposer.swift
//  Biblewaypoint
//

import Foundation
import FoundationModels

enum ExperienceComposer {
    /// Maps free text to a prayer-type key understood by `PrayerTypeToScripture.getReferences(for:)`.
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

    /// Deterministic experience (keyword routing + template reflection/prayer). Use for history replay and fallback.
    static func composeLocally(userInput: String, includePrayer: Bool) -> ExperienceModel {
        let parts = scriptureParts(for: userInput)
        let prayer = includePrayer ? defaultPrayerText : ""
        return ExperienceModel(
            reflection: reflectionLine(for: userInput, key: parts.key),
            scriptureText: parts.verse,
            scriptureReference: parts.reference,
            prayer: prayer,
            actionStep: defaultActionStep
        )
    }

    /// Scripture from local content only; reflection/prayer from on-device model when available.
    static func composeAsync(userInput: String, includePrayer: Bool) async -> ExperienceModel {
        let parts = scriptureParts(for: userInput)
        guard SystemLanguageModel.default.isAvailable else {
            return composeLocally(userInput: userInput, includePrayer: includePrayer)
        }
        do {
            let out = try await GuidanceService.generateGuidance(userInput: userInput, includePrayer: includePrayer)
            var reflection = out.reflection.trimmingCharacters(in: .whitespacesAndNewlines)
            if reflection.isEmpty {
                reflection = reflectionLine(for: userInput, key: parts.key)
            }
            let prayer = includePrayer
                ? out.prayer.trimmingCharacters(in: .whitespacesAndNewlines)
                : ""
            if includePrayer, prayer.isEmpty {
                return composeLocally(userInput: userInput, includePrayer: true)
            }
            return ExperienceModel(
                reflection: reflection,
                scriptureText: parts.verse,
                scriptureReference: parts.reference,
                prayer: prayer,
                actionStep: defaultActionStep
            )
        } catch {
            return composeLocally(userInput: userInput, includePrayer: includePrayer)
        }
    }

    private static let defaultActionStep = "Choose one small step you can take today with God."
    private static let defaultPrayerText = "Lord, meet me in this moment and quiet my heart. Help me receive what you have for me today."

    private static func scriptureParts(for userInput: String) -> (reference: String, verse: String, key: String) {
        let key = prayerTypeKey(for: userInput)
        var refs = PrayerTypeToScripture.getReferences(for: key)
        if refs.isEmpty { refs = PrayerTypeToScripture.getReferences(for: "Peace") }
        let ref = refs.first ?? ScriptureReference(reference: "Matthew 11:28", book: "Matthew", chapter: 11, verseStart: 28)
        var verse = VerseSnippets.text(for: ref.reference)
        if verse.hasPrefix("Open your Bible") { verse = VerseSnippets.text(for: "Matthew 11:28") }
        return (ref.reference, verse, key)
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
