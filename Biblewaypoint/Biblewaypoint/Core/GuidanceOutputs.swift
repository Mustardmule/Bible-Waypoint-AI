//
//  GuidanceOutputs.swift
//  Biblewaypoint — @Generable FM output shapes (V3)
//

import Foundation
import FoundationModels

@Generable(description: "A single personalized opening line for the home screen.")
struct OpeningPromptOutput {
    @Guide(description: "One short opening prompt, max 12 words, warm and specific. No preamble.")
    var prompt: String
}

@Generable(description: "Four suggestion chips for the home screen.")
struct SuggestionChipsOutput {
    @Guide(description: "3–6 words, something this user might say today.")
    var chip1: String
    @Guide(description: "3–6 words, something this user might say today.")
    var chip2: String
    @Guide(description: "3–6 words, something this user might say today.")
    var chip3: String
    @Guide(description: "3–6 words, something this user might say today.")
    var chip4: String

    var chips: [String] { [chip1, chip2, chip3, chip4].map { $0.trimmingCharacters(in: .whitespacesAndNewlines) } }
}

@Generable(description: "Brief acknowledgment only; no scripture.")
struct AcknowledgmentOutput {
    @Guide(description: "1–2 sentences acknowledging what the user said. No cliché openers.")
    var text: String
}

@Generable(description: "Personalized reflection; scripture is provided separately.")
struct ReflectionBlockOutput {
    @Guide(description: "Reflection only. Do not quote or cite Bible verses.")
    var reflection: String
}

@Generable(description: "First-person prayer.")
struct PrayerBlockOutput {
    @Guide(description: "Short prayer in first person, or empty if not requested.")
    var prayer: String
}

@Generable(description: "One next step sentence.")
struct ActionStepOutput {
    @Guide(description: "One concrete next step, max 15 words.")
    var sentence: String
}

@Generable(description: "One clarifying question.")
struct ClarificationQuestionOutput {
    @Guide(description: "Single open question, max 15 words.")
    var question: String
}
