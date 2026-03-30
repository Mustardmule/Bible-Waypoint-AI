//
//  GuidanceService.swift
//  Biblewaypoint — Apple Foundation Models for reflection + prayer only
//

import FoundationModels

enum GuidanceService {

    private static let sessionInstructions = """
    You are Waypoint, a gentle Christian spiritual companion. Respond with empathy and hope.
    Scripture is supplied separately from a verified database—you must never quote, paraphrase, cite, or invent Bible verses, references, or chapter numbers.
    """

    static func generateGuidance(userInput: String, includePrayer: Bool) async throws -> GuidanceLLMOutput {
        let model = SystemLanguageModel.default
        guard model.isAvailable else {
            throw GuidanceError.modelUnavailable
        }

        let session = LanguageModelSession(
            model: model,
            instructions: sessionInstructions
        )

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
}

enum GuidanceError: Error {
    case modelUnavailable
}
