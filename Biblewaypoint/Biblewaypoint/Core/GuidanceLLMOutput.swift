//
//  GuidanceLLMOutput.swift
//  Biblewaypoint — structured on-device generation (no scripture text)
//

import FoundationModels

@Generable(description: "Spiritual guidance without quoting or inventing Bible verses.")
struct GuidanceLLMOutput {
    @Guide(description: "2–4 warm, empathetic sentences. Do not quote or cite Scripture.")
    var reflection: String

    @Guide(description: "A brief prayer to God (2–3 sentences), or empty if not requested.")
    var prayer: String
}
