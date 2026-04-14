//
//  WaypointUserProfile.swift
//

import Foundation
import SwiftData

@Model
final class WaypointUserProfile {
    @Attribute(.unique) var id: UUID
    var onboardingCompleted: Bool
    var motivationsJSON: String
    var topicsJSON: String
    var experienceLevelRaw: String
    /// e.g. catholic, protestant, exploring — see `OnboardingContent`
    var faithTraditionRaw: String
    var seasonalEnabled: Bool
    /// brief | standard | relaxed — typical time per session
    var sessionLengthRaw: String
    /// JSON: `InferredTraits` — updated after each completed moment
    @Attribute var inferredTraitsJSON: String = TraitEvolution.bootstrapJSON

    init(
        id: UUID = UUID(),
        onboardingCompleted: Bool = false,
        motivationsJSON: String = "[]",
        topicsJSON: String = "[]",
        experienceLevelRaw: String = "beginner",
        faithTraditionRaw: String = "",
        seasonalEnabled: Bool = true,
        sessionLengthRaw: String = "standard",
        inferredTraitsJSON: String = TraitEvolution.bootstrapJSON
    ) {
        self.id = id
        self.onboardingCompleted = onboardingCompleted
        self.motivationsJSON = motivationsJSON
        self.topicsJSON = topicsJSON
        self.experienceLevelRaw = experienceLevelRaw
        self.faithTraditionRaw = faithTraditionRaw
        self.seasonalEnabled = seasonalEnabled
        self.sessionLengthRaw = sessionLengthRaw
        self.inferredTraitsJSON = inferredTraitsJSON
    }
}
