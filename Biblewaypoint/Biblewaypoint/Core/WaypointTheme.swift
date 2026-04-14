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

    /// Full-screen gradient (Figma Biblewaypoint-2, node `19:740` / `19:742` — App frame).
    /// `linear-gradient(114.715deg, #FEF3C6 0%, #FFF7ED 31.731%, #DBEAFE 100%)`
    static var amberBackgroundGradient: LinearGradient {
        let (start, end) = linearGradientEndpoints(angleDegrees: 114.715)
        return LinearGradient(
            stops: [
                .init(color: Color(red: 254 / 255, green: 243 / 255, blue: 198 / 255), location: 0),
                .init(color: Color(red: 255 / 255, green: 247 / 255, blue: 237 / 255), location: 0.317_31),
                .init(color: Color(red: 219 / 255, green: 234 / 255, blue: 254 / 255), location: 1),
            ],
            startPoint: start,
            endPoint: end
        )
    }

    /// Maps CSS `linear-gradient` angle (0° = up, clockwise) to SwiftUI `UnitPoint` endpoints through the center.
    private static func linearGradientEndpoints(angleDegrees: Double) -> (UnitPoint, UnitPoint) {
        let rad = angleDegrees * .pi / 180
        let dx = sin(rad)
        let dy = -cos(rad)
        let start = UnitPoint(x: 0.5 - dx * 0.5, y: 0.5 - dy * 0.5)
        let end = UnitPoint(x: 0.5 + dx * 0.5, y: 0.5 + dy * 0.5)
        return (start, end)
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

        // MARK: Conversation surface (experience) — lighter than global headline/body
        /// Italic reflection line (Figma was 18pt; reduced for visual weight)
        static let conversationReflection: CGFloat = 16
        /// Georgia scripture quote inside card
        static let conversationScripture: CGFloat = 17
        /// Prayer line and next-action prompt
        static let conversationBody: CGFloat = 15
        /// Reference line under quote (— Matthew 11:28)
        static let conversationReference: CGFloat = 13
    }

    /// Bottom-composer row target height (Swiftguide § InputState compressed)
    static let composerBarMinHeight: CGFloat = 60
}
