//
//  CrisisGate.swift
//  Biblewaypoint
//

import Foundation

enum CrisisGate {
    static let keywords = [
        "suicide", "kill myself", "end my life", "self-harm", "hurt myself",
        "want to die", "don't want to be here", "not worth living",
        "no reason to live", "better off dead", "ending it all", "take my own life"
    ]

    static func isCrisis(_ text: String) -> Bool {
        let lower = text.lowercased()
        return keywords.contains { lower.contains($0) }
    }
}
