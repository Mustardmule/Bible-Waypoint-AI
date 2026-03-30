//
//  WaypointTheme.swift
//  Biblewaypoint — tokens pulled from Figma (node 5:1081)
//

import SwiftUI

enum WaypointTheme {

    // MARK: - Colors (Figma exact)

    /// Primary body text — rgba(70, 25, 1, 0.9)
    static let textPrimary = Color(red: 0.275, green: 0.098, blue: 0.004).opacity(0.9)

    /// Secondary labels — rgba(123, 51, 6, 0.6)
    static let textSecondary = Color(red: 0.482, green: 0.200, blue: 0.024).opacity(0.6)

    /// Tertiary / hints — rgba(123, 51, 6, 0.4)
    static let textTertiary = Color(red: 0.482, green: 0.200, blue: 0.024).opacity(0.4)

    /// CTAs, toggles, key icons — warm terracotta
    static let accent = Color(red: 0.76, green: 0.30, blue: 0.14)

    /// Subtle accent wash (e.g. highlights)
    static let accentLight = Color(red: 0.76, green: 0.30, blue: 0.14).opacity(0.1)

    /// Input field glass fill — rgba(255,255,255,0.7) (Figma)
    static let whiteGlass = Color.white.opacity(0.7)
    static let whiteGlassHover = Color.white.opacity(0.85)

    /// Suggestion chip fill — rgba(255,255,255,0.5) (Figma)
    static let chipGlass = Color.white.opacity(0.5)

    /// Same as `accent` — send / primary action
    static let sendButton = accent

    /// Solid deep brown for headings and icon emphasis — rgba(123,51,6,0.8)
    static let amberDeep = Color(red: 0.482, green: 0.200, blue: 0.024)

    /// Mid brown for secondary emphasis — rgba(123,51,6,0.7)
    static let amberMuted = Color(red: 0.482, green: 0.200, blue: 0.024)

    /// Clarification / dark glass cards
    static let clarificationCard = Color(red: 0.17, green: 0.21, blue: 0.27)

    /// Onboarding confirmation panel
    static let confirmationBeige = Color(red: 0.97, green: 0.94, blue: 0.86)

    /// Full-screen gradient behind photo (Figma: 114.7deg amber-100 → orange-50 → blue-100)
    static var amberBackgroundGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 0.996, green: 0.953, blue: 0.776),   // #FEF3C6 amber-100
                Color(red: 1.000, green: 0.969, blue: 0.929),   // #FFF7ED orange-50
                Color(red: 0.859, green: 0.918, blue: 0.996),   // #DBEAFE blue-100
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    // MARK: - Spacing (4pt grid)

    enum Spacing {
        static let s2: CGFloat = 8
        static let s3: CGFloat = 12
        static let s4: CGFloat = 16
        static let s6: CGFloat = 24
        static let s8: CGFloat = 32
        static let s12: CGFloat = 48
        static let s16: CGFloat = 64
    }

    /// Outer insets for primary app surfaces (inside the safe area).
    enum ScreenEdge {
        static let horizontal: CGFloat = 20
        static let vertical: CGFloat = 16
    }

    // MARK: - Corner radius

    enum Radius {
        static let small: CGFloat = 12
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
    }

    // MARK: - Type scale (points)

    enum FontSize {
        static let displayLarge: CGFloat = 32
        static let displayMedium: CGFloat = 28
        static let title: CGFloat = 24
        static let headline: CGFloat = 20
        static let body: CGFloat = 16
        static let bodySmall: CGFloat = 14
        static let caption: CGFloat = 12
    }

    /// Bottom-composer row target height (Swiftguide § InputState compressed)
    static let composerBarMinHeight: CGFloat = 60
}
