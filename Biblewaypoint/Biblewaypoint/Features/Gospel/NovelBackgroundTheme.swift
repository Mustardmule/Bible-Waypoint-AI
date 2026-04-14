//
//  NovelBackgroundTheme.swift
//  Biblewaypoint — per-story Novel Mode atmosphere (aligned with deck card families + Waypoint tokens)
//

import SwiftUI

/// Dark cinematic backgrounds for Novel Mode. Each gospel story maps to one theme deterministically
/// so opening the same story always feels the same, while different stories cycle variety.
enum NovelBackgroundTheme: CaseIterable, Equatable {
    /// Original warm umber / ember (gospel card’s honey shadow as a dark room).
    case emberWarm
    /// Deep honey and caramel — cousin to the gospel card cream gradient.
    case goldenHarvest
    /// Cool lift from the app shell gradient’s blue end (`#DBEAFE`), kept moody.
    case indigoDawn
    /// Terracotta undertone — `WaypointTheme.accent` family.
    case terracottaDepth
    /// Soft violet echo — prayer-card purple, very dark.
    case twilightViolet
    /// Earth / olive night — brown–sage from amber–green range.
    case sageNight

    /// Same story id → same theme across launches (does not use `String.hash`, which is salted).
    static func forStory(id: String) -> NovelBackgroundTheme {
        let idx = stableHash(id) % allCases.count
        return Self.allCases[idx]
    }

    private static func stableHash(_ string: String) -> Int {
        var h = 5381
        for u in string.utf8 {
            h = ((h << 5) &+ h) &+ Int(u)
        }
        return abs(h)
    }

    // MARK: Full-screen base

    /// Three-stop linear gradient (top-leading → bottom-trailing).
    var gradientColors: [Color] {
        switch self {
        case .emberWarm:
            return [
                Color(red: 0.22, green: 0.10, blue: 0.03),
                Color(red: 0.35, green: 0.15, blue: 0.04),
                Color(red: 0.25, green: 0.11, blue: 0.04),
            ]
        case .goldenHarvest:
            return [
                Color(red: 0.26, green: 0.14, blue: 0.05),
                Color(red: 0.38, green: 0.24, blue: 0.08),
                Color(red: 0.30, green: 0.18, blue: 0.06),
            ]
        case .indigoDawn:
            return [
                Color(red: 0.10, green: 0.12, blue: 0.20),
                Color(red: 0.14, green: 0.17, blue: 0.26),
                Color(red: 0.11, green: 0.14, blue: 0.22),
            ]
        case .terracottaDepth:
            return [
                Color(red: 0.24, green: 0.11, blue: 0.07),
                Color(red: 0.34, green: 0.16, blue: 0.10),
                Color(red: 0.28, green: 0.13, blue: 0.09),
            ]
        case .twilightViolet:
            return [
                Color(red: 0.16, green: 0.11, blue: 0.20),
                Color(red: 0.22, green: 0.15, blue: 0.28),
                Color(red: 0.18, green: 0.12, blue: 0.22),
            ]
        case .sageNight:
            return [
                Color(red: 0.14, green: 0.16, blue: 0.12),
                Color(red: 0.20, green: 0.22, blue: 0.17),
                Color(red: 0.16, green: 0.18, blue: 0.14),
            ]
        }
    }

    /// Breathing radial in `NovelBackground` (center glow).
    var radialGlowHigh: Color {
        switch self {
        case .emberWarm:
            return Color(red: 0.75, green: 0.40, blue: 0.10)
        case .goldenHarvest:
            return Color(red: 0.92, green: 0.70, blue: 0.28)
        case .indigoDawn:
            return Color(red: 0.42, green: 0.55, blue: 0.82)
        case .terracottaDepth:
            return WaypointTheme.accent.opacity(0.95)
        case .twilightViolet:
            return Color(red: 0.58, green: 0.38, blue: 0.72)
        case .sageNight:
            return Color(red: 0.48, green: 0.52, blue: 0.32)
        }
    }

    // MARK: Stage direction (book halo — matches theme family)

    var stageHaloInner: Color {
        radialGlowHigh.opacity(0.28)
    }

    var stageIconAccent: Color {
        switch self {
        case .emberWarm, .goldenHarvest:
            return Color(red: 1.00, green: 0.87, blue: 0.55)
        case .indigoDawn:
            return Color(red: 0.72, green: 0.80, blue: 0.98)
        case .terracottaDepth:
            return Color(red: 0.95, green: 0.55, blue: 0.42)
        case .twilightViolet:
            return Color(red: 0.88, green: 0.72, blue: 0.98)
        case .sageNight:
            return Color(red: 0.78, green: 0.86, blue: 0.62)
        }
    }
}
