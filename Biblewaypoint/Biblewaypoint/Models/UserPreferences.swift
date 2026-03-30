//
//  UserPreferences.swift
//  Biblewaypoint
//

import Foundation
import SwiftData

@Model
final class UserPreferences {
    @Attribute(.unique) var id: UUID
    var tone: String
    var experienceDepth: String
    var translation: String
    var includePrayer: Bool
    var dailyReminders: Bool

    init(
        id: UUID = UUID(),
        tone: String = "Gentle & Comforting",
        experienceDepth: String = "Brief Moment",
        translation: String = "KJV",
        includePrayer: Bool = true,
        dailyReminders: Bool = false
    ) {
        self.id = id
        self.tone = tone
        self.experienceDepth = experienceDepth
        self.translation = translation
        self.includePrayer = includePrayer
        self.dailyReminders = dailyReminders
    }
}
