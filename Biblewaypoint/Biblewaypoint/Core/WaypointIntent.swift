//
//  WaypointIntent.swift
//  Biblewaypoint — V3 intent classification for scripture + guidance routing
//

import Foundation

/// Classified spiritual intent (keyword-first; FM may refine later).
enum WaypointIntent: String, CaseIterable, Sendable {
    case anxiety
    case grief
    case purpose
    case gratitude
    case guidance
    case doubt
    case stress
    case peace
    case unknown

    /// Maps to `PrayerTypeToScripture` lookup keys and emotional categories.
    var prayerTypeKey: String {
        switch self {
        case .anxiety: return PrayerType.Emotional.anxietyAndFear
        case .grief: return PrayerType.Emotional.griefAndLoss
        case .purpose, .guidance: return "Guidance"
        case .gratitude: return PrayerType.Emotional.gratitudeAndJoy
        case .doubt: return PrayerType.LifeTransitions.facingDifficultDecisions
        case .stress: return PrayerType.Emotional.stressAndOverwhelm
        case .peace: return "Peace"
        case .unknown: return PrayerType.Emotional.stressAndOverwhelm
        }
    }

    var displayLabel: String { rawValue.capitalized }
}
