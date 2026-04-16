//
//  GuidanceService.swift
//  Biblewaypoint — Apple Foundation Models (V3 multi-call pipeline)
//

import Foundation
import FoundationModels

enum GuidanceService {

    private static func makeSession(instructions: String) -> LanguageModelSession {
        LanguageModelSession(
            model: SystemLanguageModel.default,
            instructions: instructions
        )
    }

    static func isModelAvailable() -> Bool {
        SystemLanguageModel.default.isAvailable
    }

    // MARK: - Legacy (history / fallback)

    static func generateGuidance(userInput: String, includePrayer: Bool) async throws -> GuidanceLLMOutput {
        let session = makeSession(instructions: WaypointPrompts.baseCompanion)
        let prompt = """
        The user wrote:
        \(userInput)

        Generate reflection and prayer following the schema. \
        \(includePrayer ? "Include a sincere short prayer." : "Set prayer to an empty string.")
        """
        let response = try await session.respond(to: prompt, generating: GuidanceLLMOutput.self)
        var out = response.content
        if !includePrayer {
            out = GuidanceLLMOutput(reflection: out.reflection, prayer: "")
        }
        return out
    }

    // MARK: - V3 — Home session open

    static func generateHomeOpening(context: ContextObject) async throws -> String {
        let session = makeSession(instructions: WaypointPrompts.homescreenOpening)
        let response = try await session.respond(
            to: context.asPromptContext(),
            generating: OpeningPromptOutput.self
        )
        let line = response.content.prompt.trimmingCharacters(in: .whitespacesAndNewlines)
        return line.isEmpty ? Self.fallbackOpeningLine : line
    }

    static func generateHomeChips(context: ContextObject) async throws -> [String] {
        let session = makeSession(instructions: WaypointPrompts.suggestionChips)
        let response = try await session.respond(
            to: context.asPromptContext(),
            generating: SuggestionChipsOutput.self
        )
        let merged = Self.dedupeChipsAndFill(from: response.content.chips)
        return merged.count == 4 ? merged : Self.defaultChips
    }

    /// Keeps first occurrence of each phrase (case-insensitive), then pads from `defaultChips` so the model cannot fill all four slots with duplicates.
    private static func dedupeChipsAndFill(from raw: [String]) -> [String] {
        var seen = Set<String>()
        var out: [String] = []
        for s in raw {
            let t = s.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !t.isEmpty else { continue }
            let key = t.lowercased()
            guard !seen.contains(key) else { continue }
            seen.insert(key)
            out.append(t)
            if out.count == 4 { return out }
        }
        for c in defaultChips {
            guard out.count < 4 else { break }
            let key = c.lowercased()
            guard !seen.contains(key) else { continue }
            seen.insert(key)
            out.append(c)
        }
        return Array(out.prefix(4))
    }

    static let defaultChips: [String] = [
        "I need peace",
        "I feel overwhelmed",
        "I need direction",
        "I'm struggling",
    ]

    private static let fallbackOpeningLine = "What's stirring in your heart today?"

    // MARK: - V3 — Submit pipeline

    static func generateAcknowledgment(
        userInput: String,
        context: ContextObject,
        intent: WaypointIntent
    ) async throws -> String {
        var ctx = context
        ctx.userInput = userInput
        let session = makeSession(instructions: WaypointPrompts.acknowledgment(intent: intent))
        let response = try await session.respond(
            to: ctx.asPromptContext(),
            generating: AcknowledgmentOutput.self
        )
        return response.content.text.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    static func generateReflection(
        userInput: String,
        verseReference: String,
        versePreview: String,
        context: ContextObject,
        intent: WaypointIntent
    ) async throws -> String {
        var ctx = context
        ctx.userInput = userInput
        let session = makeSession(
            instructions: WaypointPrompts.reflection(
                intent: intent,
                context: context,
                verseReference: verseReference,
                versePreview: versePreview
            )
        )
        let response = try await session.respond(
            to: ctx.asPromptContext(),
            generating: ReflectionBlockOutput.self
        )
        var text = response.content.reflection.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.isEmpty { text = Self.fallbackReflection(userInput: userInput, intent: intent) }
        return text
    }

    static func generatePrayer(
        userInput: String,
        reflection: String,
        context: ContextObject,
        translation: String
    ) async throws -> String {
        var ctx = context
        ctx.userInput = userInput
        let session = makeSession(instructions: WaypointPrompts.prayer(context: context, translation: translation))
        let combined = """
        \(ctx.asPromptContext())

        Reflection written (do not repeat verbatim; let prayer echo its spirit):
        \(reflection)
        """
        let response = try await session.respond(
            to: combined,
            generating: PrayerBlockOutput.self
        )
        return response.content.prayer.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    static func generateActionStep(
        userInput: String,
        intent: WaypointIntent,
        reflectionSummary: String
    ) async throws -> String {
        let session = makeSession(instructions: WaypointPrompts.actionStep(intent: intent))
        let prompt = """
        User said: \(userInput)
        Intent: \(intent.rawValue)
        Reflection summary: \(reflectionSummary.prefix(200))
        """
        let response = try await session.respond(
            to: prompt,
            generating: ActionStepOutput.self
        )
        let s = response.content.sentence.trimmingCharacters(in: .whitespacesAndNewlines)
        return s.isEmpty ? "Choose one small step you can take today with God." : s
    }

    static func generateContinuationAcknowledgment(
        userInput: String,
        context: ContextObject,
        intent: WaypointIntent
    ) async throws -> String {
        var ctx = context
        ctx.userInput = userInput
        let session = makeSession(instructions: WaypointPrompts.continuationAcknowledgment(intent: intent))
        let response = try await session.respond(to: ctx.asPromptContext(), generating: AcknowledgmentOutput.self)
        return response.content.text.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    static func generateContinuationReflection(
        userInput: String,
        verseReference: String,
        versePreview: String,
        context: ContextObject,
        intent: WaypointIntent
    ) async throws -> String {
        var ctx = context
        ctx.userInput = userInput
        let session = makeSession(instructions: WaypointPrompts.continuationReflection(
            intent: intent,
            context: context,
            verseReference: verseReference,
            versePreview: versePreview
        ))
        let response = try await session.respond(to: ctx.asPromptContext(), generating: ReflectionBlockOutput.self)
        var text = response.content.reflection.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.isEmpty { text = fallbackReflection(userInput: userInput, intent: intent) }
        return text
    }

    static func generateFollowUpPrompt(context: ContextObject) async throws -> String {
        let session = makeSession(instructions: WaypointPrompts.followUpTurn())
        let response = try await session.respond(
            to: context.asPromptContext(),
            generating: ClarificationQuestionOutput.self
        )
        let q = response.content.question.trimmingCharacters(in: .whitespacesAndNewlines)
        return q.isEmpty ? "Can you say a little more about what's going on?" : q
    }

    private static func fallbackReflection(userInput: String, intent: WaypointIntent) -> String {
        "You mentioned \(userInput.prefix(80))\(userInput.count > 80 ? "…" : "") — Scripture often meets us in that honest place."
    }
}

enum GuidanceError: Error {
    case modelUnavailable
}
