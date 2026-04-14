//
//  TraitEvolution.swift
//  Biblewaypoint — lightweight evolving hints from session history (PRD sketch)
//

import Foundation

/// Stored in `WaypointUserProfile.inferredTraitsJSON`.
struct InferredTraits: Codable, Equatable, Sendable {
    /// Most recent first; capped in code.
    var recentIntentRaws: [String]
    var totalMomentsRecorded: Int

    static let empty = InferredTraits(recentIntentRaws: [], totalMomentsRecorded: 0)

    /// One line for FM context — not invasive.
    func summaryLine() -> String {
        if recentIntentRaws.isEmpty, totalMomentsRecorded == 0 {
            return "(no history yet)"
        }
        let intents = recentIntentRaws.prefix(5).joined(separator: ", ")
        return "Recent themes: \(intents). Total moments logged: \(totalMomentsRecorded)."
    }
}

enum TraitEvolution {

    static func decode(from json: String) -> InferredTraits {
        guard let data = json.data(using: .utf8),
              let t = try? JSONDecoder().decode(InferredTraits.self, from: data) else {
            return .empty
        }
        return t
    }

    static func encode(_ traits: InferredTraits) -> String {
        guard let data = try? JSONEncoder().encode(traits) else { return "{}" }
        return String(data: data, encoding: .utf8) ?? "{}"
    }

    /// Default JSON for new profiles (SwiftData migration-safe).
    static var bootstrapJSON: String {
        encode(.empty)
    }

    static func recordMoment(profile: WaypointUserProfile, intent: WaypointIntent) {
        var t = decode(from: profile.inferredTraitsJSON)
        var recent = [intent.rawValue] + t.recentIntentRaws
        if recent.count > 8 {
            recent = Array(recent.prefix(8))
        }
        t.recentIntentRaws = recent
        t.totalMomentsRecorded = t.totalMomentsRecorded + 1
        profile.inferredTraitsJSON = encode(t)
    }
}
