//
//  CrisisGate.swift
//  Biblewaypoint
//

import Foundation

enum CrisisGate {
    static let keywords = ["suicide", "kill myself", "end my life", "self-harm", "hurt myself"]

    static func isCrisis(_ text: String) -> Bool {
        let lower = text.lowercased()
        return keywords.contains { lower.contains($0) }
    }
}
