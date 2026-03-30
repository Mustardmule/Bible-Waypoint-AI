//
//  WaypointUserProfile.swift
//  Biblewaypoint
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

    init(
        id: UUID = UUID(),
        onboardingCompleted: Bool = false,
        motivationsJSON: String = "[]",
        topicsJSON: String = "[]",
        experienceLevelRaw: String = "beginner",
        faithTraditionRaw: String = "",
        seasonalEnabled: Bool = true
    ) {
        self.id = id
        self.onboardingCompleted = onboardingCompleted
        self.motivationsJSON = motivationsJSON
        self.topicsJSON = topicsJSON
        self.experienceLevelRaw = experienceLevelRaw
        self.faithTraditionRaw = faithTraditionRaw
        self.seasonalEnabled = seasonalEnabled
    }
}
