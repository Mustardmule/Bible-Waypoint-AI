//
//  SessionCurator.swift
//  Biblewaypoint — Proactively selects ambient cards for the home surface
//

import Foundation

enum SessionCurator {

    /// Resolves which ambient cards to show on session open.
    /// Returns up to 3 cards — content that adds something the headline doesn't already say.
    /// Time-of-day is intentionally excluded: the FM-generated headline handles that context.
    static func curate(context: ContextObject) -> [AmbientCard] {
        var cards: [AmbientCard] = []

        // 1. Seasonal card — something happening in Scripture this month
        let month = Calendar.current.component(.month, from: Date())
        if context.seasonalEnabled, let seasonal = AmbientContent.seasonalCard(for: month) {
            cards.append(.seasonal(seasonal))
        }

        // 2. Story card — matched to onboarding topics, intent, time, and weekday
        if let story = AmbientContent.resolveStoryCard(for: context) {
            cards.append(.story(story))
        }

        // 3. Traditional prayer — only when it adds something distinct
        if let prayer = resolveTraditionalPrayer(context: context) {
            cards.append(.traditionalPrayer(prayer))
        }

        return Array(cards.prefix(3))
    }

    // MARK: - Traditional Prayer Resolution

    private static func resolveTraditionalPrayer(context: ContextObject) -> TraditionalPrayerCard? {
        let intent = context.inferredIntent
        let topics = context.emotionalTopics.map { $0.lowercased() }

        // Serenity Prayer → anxiety, stress, overwhelm
        if intent == .anxiety || intent == .stress ||
            topics.contains(where: { $0.contains("anxiety") || $0.contains("stress") || $0.contains("overwhelm") }) {
            return AmbientContent.traditionalPrayers.first { $0.title == "The Serenity Prayer" }
        }

        // Jesus Prayer → grief, doubt, loneliness — a breath prayer for heavy moments
        if intent == .grief || intent == .doubt ||
            topics.contains(where: { $0.contains("grief") || $0.contains("loss") || $0.contains("lonely") }) {
            return AmbientContent.traditionalPrayers.first { $0.title == "The Jesus Prayer" }
        }

        // Lord's Prayer → only for brand new users on their first few sessions
        if context.sessionCount < 3 {
            return AmbientContent.traditionalPrayers.first { $0.title == "The Lord's Prayer" }
        }

        // Returning users with deeper familiarity — Apostles' Creed
        if context.scriptureFamiliarity == "regular" || context.scriptureFamiliarity == "deep" {
            return AmbientContent.traditionalPrayers.first { $0.title == "The Apostles' Creed" }
        }

        return nil
    }
}
