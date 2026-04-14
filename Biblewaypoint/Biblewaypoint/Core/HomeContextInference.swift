//
//  HomeContextInference.swift
//  Biblewaypoint — Infers deck intent from onboarding + last session when the user has not typed yet.
//

import Foundation

enum HomeContextInference {

    /// Maps stored motivations, feeling topics, and recent input to a routing intent for scripture, prayer, and story cards.
    static func inferredIntentForDeck(profile: WaypointUserProfile?, lastMoment: MomentRecord?) -> WaypointIntent {
        let topics = profile.map { ProfileJSONCoding.decodeStrings($0.topicsJSON) } ?? []
        let motivations = profile.map { ProfileJSONCoding.decodeStrings($0.motivationsJSON) } ?? []
        let blob = (topics + motivations).joined(separator: " ").lowercased()
        let last = lastMoment?.userInputText.lowercased() ?? ""
        let combined = blob + " " + last

        if combined.contains("grief") || combined.contains("loss") || combined.contains("loneliness") { return .grief }
        if combined.contains("anxiety") || combined.contains("fear") { return .anxiety }
        if combined.contains("stress") || combined.contains("overwhelm") { return .stress }
        if combined.contains("anger") || combined.contains("frustration") { return .stress }
        if combined.contains("questions about faith") { return .doubt }
        if combined.contains("relationships") { return .guidance }
        if combined.contains("work or purpose") { return .purpose }
        if combined.contains("peace") || combined.contains("comfort") { return .peace }
        if combined.contains("direction") || combined.contains("looking for direction") { return .guidance }
        if combined.contains("processing something difficult") { return .stress }
        if combined.contains("curious about scripture") || combined.contains("know god better") { return .purpose }

        return .unknown
    }
}
