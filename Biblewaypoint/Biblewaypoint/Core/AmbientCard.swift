//
//  AmbientCard.swift
//  Biblewaypoint — Proactive home surface content cards
//

import Foundation

// MARK: - Card Types

enum AmbientCard: Identifiable, Equatable {
    case timeOfDay(TimeOfDayCard)
    case seasonal(SeasonalCard)
    case story(StoryCard)
    case traditionalPrayer(TraditionalPrayerCard)

    var id: String {
        switch self {
        case .timeOfDay(let c):         return "tod_\(c.slot.rawValue)"
        case .seasonal(let c):          return "seasonal_\(c.month)"
        case .story(let c):             return "story_\(c.title)"
        case .traditionalPrayer(let c): return "prayer_\(c.title)"
        }
    }

    var icon: String {
        switch self {
        case .timeOfDay(let c):
            switch c.slot {
            case .morning:   return "sunrise"
            case .afternoon: return "sun.max"
            case .evening:   return "moon.stars"
            }
        case .seasonal:          return "book.closed"
        case .story:             return "text.book.closed"
        case .traditionalPrayer: return "hands.sparkles"
        }
    }

    var title: String {
        switch self {
        case .timeOfDay(let c):         return c.title
        case .seasonal(let c):          return c.title
        case .story(let c):             return c.title
        case .traditionalPrayer(let c): return c.title
        }
    }

    var subtitle: String {
        switch self {
        case .timeOfDay(let c):         return c.subtitle
        case .seasonal(let c):          return c.subtitle
        case .story(let c):             return c.tagline
        case .traditionalPrayer(let c): return c.summary
        }
    }

    /// The text handed to the experience pipeline when the user taps this card.
    var experiencePrompt: String {
        switch self {
        case .timeOfDay(let c):         return c.prompt
        case .seasonal(let c):          return c.prompt
        case .story(let c):             return "I'd like to read about \(c.title) — \(c.tagline)"
        case .traditionalPrayer(let c): return "I'd like to pray \(c.title)"
        }
    }

    /// When set, scripture for the experience is anchored to this reference (seasonal / story cards).
    var anchoredScriptureReference: String? {
        switch self {
        case .seasonal(let c):
            return Self.normalizeReference(c.scriptureRef)
        case .story(let c):
            return Self.normalizeReference(c.scriptureRef)
        case .timeOfDay, .traditionalPrayer:
            return nil
        }
    }

    /// Full prayer text for traditional-prayer cards (shown as the prayer block).
    var traditionalPrayerFullText: String? {
        if case .traditionalPrayer(let c) = self { return c.body }
        return nil
    }

    /// Replaces typographic dashes so `VerseSnippets` can parse ranges.
    private static func normalizeReference(_ ref: String) -> String {
        ref
            .replacingOccurrences(of: "\u{2013}", with: "-")
            .replacingOccurrences(of: "\u{2014}", with: "-")
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

// MARK: - Time of Day

enum DaySlot: String, Equatable {
    case morning, afternoon, evening
}

struct TimeOfDayCard: Equatable {
    let slot: DaySlot
    let title: String
    let subtitle: String
    let prompt: String
}

// MARK: - Seasonal

struct SeasonalCard: Equatable {
    let month: Int
    let title: String       // e.g. "Around This Time: April"
    let subtitle: String    // one-line summary
    let prompt: String      // passed to experience pipeline
    let scriptureRef: String
}

// MARK: - Story

struct StoryCard: Equatable, Hashable {
    let title: String
    let tagline: String
    let narrativeText: String
    let scriptureRef: String
    let semanticTags: [String]
}

// MARK: - Traditional Prayer

struct TraditionalPrayerCard: Equatable {
    let title: String
    let summary: String
    let body: String
}

// MARK: - Static Content Catalogue
// Self-contained — no external dependency, no database required.

enum AmbientContent {

    // MARK: Time of Day

    static func timeOfDayCard(for slot: DaySlot) -> TimeOfDayCard {
        switch slot {
        case .morning:
            return TimeOfDayCard(
                slot: .morning,
                title: "Morning Prayer",
                subtitle: "Start your day held, not alone",
                prompt: "I want to begin my morning with prayer and a word from Scripture"
            )
        case .afternoon:
            return TimeOfDayCard(
                slot: .afternoon,
                title: "Midday Pause",
                subtitle: "A breath in the middle of the day",
                prompt: "I need a moment to pause and reconnect with God in the middle of my day"
            )
        case .evening:
            return TimeOfDayCard(
                slot: .evening,
                title: "Evening Reflection",
                subtitle: "Reflect on your day and give thanks",
                prompt: "I want to reflect on my day and bring it to God before I rest"
            )
        }
    }

    static func currentDaySlot() -> DaySlot {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12:  return .morning
        case 12..<17: return .afternoon
        default:      return .evening
        }
    }

    // MARK: Seasonal Events (12 months)

    static let seasonalEvents: [SeasonalCard] = [
        SeasonalCard(
            month: 1,
            title: "Around This Time: January",
            subtitle: "Jesus steps into the Jordan — heaven opens",
            prompt: "Tell me about Jesus' baptism and what it means",
            scriptureRef: "Matthew 3:13-17"
        ),
        SeasonalCard(
            month: 2,
            title: "Around This Time: February",
            subtitle: "Jesus transfigured on the mountain",
            prompt: "I'd like to reflect on the Transfiguration and what it reveals about Jesus",
            scriptureRef: "Matthew 17:1-9"
        ),
        SeasonalCard(
            month: 3,
            title: "Around This Time: March",
            subtitle: "Crowds welcome Jesus into Jerusalem",
            prompt: "I want to reflect on Jesus' triumphal entry and what His kingdom means",
            scriptureRef: "Matthew 21:1-11"
        ),
        SeasonalCard(
            month: 4,
            title: "Around This Time: April",
            subtitle: "Families stood ready, sandals on, bread unleavened",
            prompt: "I want to reflect on the Israelites preparing for the Exodus — standing ready to move",
            scriptureRef: "Exodus 12:11-14"
        ),
        SeasonalCard(
            month: 5,
            title: "Around This Time: May",
            subtitle: "Jesus ascends — disciples filled with joy",
            prompt: "I want to reflect on the Ascension and the hope of Jesus' return",
            scriptureRef: "Acts 1:1-11"
        ),
        SeasonalCard(
            month: 6,
            title: "Around This Time: June",
            subtitle: "The Holy Spirit descends at Pentecost",
            prompt: "I want to reflect on Pentecost and what the Holy Spirit means for my life",
            scriptureRef: "Acts 2:1-13"
        ),
        SeasonalCard(
            month: 7,
            title: "Around This Time: July",
            subtitle: "Paul and Barnabas sent out to carry the gospel",
            prompt: "I want to reflect on Paul's missionary journey and how God calls us to go",
            scriptureRef: "Acts 13:1-12"
        ),
        SeasonalCard(
            month: 8,
            title: "Around This Time: August",
            subtitle: "Peter's vision — grace extends to all",
            prompt: "I want to reflect on Peter's vision and how God breaks down walls between people",
            scriptureRef: "Acts 10:9-16"
        ),
        SeasonalCard(
            month: 9,
            title: "Around This Time: September",
            subtitle: "Daniel faithful even in the lion's den",
            prompt: "I want to reflect on Daniel's faithfulness under pressure",
            scriptureRef: "Daniel 6:1-23"
        ),
        SeasonalCard(
            month: 10,
            title: "Around This Time: October",
            subtitle: "A father runs to meet his returning son",
            prompt: "I want to reflect on the Prodigal Son and what it means to come home to God",
            scriptureRef: "Luke 15:11-32"
        ),
        SeasonalCard(
            month: 11,
            title: "Around This Time: November",
            subtitle: "God fulfills His promise — Isaac is born",
            prompt: "I want to reflect on the birth of Isaac and God keeping His promises",
            scriptureRef: "Genesis 21:1-7"
        ),
        SeasonalCard(
            month: 12,
            title: "Around This Time: December",
            subtitle: "The Word becomes flesh — Emmanuel",
            prompt: "I want to sit with the story of Christ's birth and what it means that God came near",
            scriptureRef: "Luke 2:1-20"
        )
    ]

    static func seasonalCard(for month: Int) -> SeasonalCard? {
        seasonalEvents.first { $0.month == month }
    }

    // MARK: Stories (curated readable narratives — `CuratedBibleStoryCatalog`)

    /// Snapshot of curated catalogue at first use (full narratives + tag matching).
    static let stories: [StoryCard] = CuratedBibleStoryCatalog.stories.map { $0.asStoryCard() }

    /// Stories whose semantic tags appear in the joined onboarding / intent text (substring match).
    static func stories(for tags: [String]) -> [StoryCard] {
        let blob = tags.joined(separator: " ").lowercased()
        guard !blob.isEmpty else { return [] }
        return stories.filter { story in
            story.semanticTags.contains { blob.contains($0) }
        }
    }

    /// Semantic tags aligned with `WaypointIntent` for story retrieval (shared with session ambient cards).
    static func semanticTags(for intent: WaypointIntent) -> [String] {
        switch intent {
        case .anxiety:   return ["anxiety", "fear", "stress", "overwhelm"]
        case .grief:     return ["grief", "loss", "loneliness", "sorrow"]
        case .purpose:   return ["purpose", "calling", "guidance", "direction"]
        case .gratitude: return ["gratitude", "joy", "thankfulness"]
        case .guidance:  return ["guidance", "decision", "direction", "purpose"]
        case .doubt:     return ["doubt", "faith", "questions", "depression"]
        case .stress:    return ["stress", "overwhelm", "anxiety", "burnout"]
        case .peace:     return ["peace", "rest", "calm", "stillness"]
        case .unknown:   return []
        }
    }

    /// Story for ambient strip: tag match when possible; new users get a seeded pick; returning users may get none if nothing fits.
    static func resolveStoryCard(for context: ContextObject) -> StoryCard? {
        var tagStrings: [String] = []
        tagStrings.append(contentsOf: context.emotionalTopics.map { $0.lowercased() })
        tagStrings.append(contentsOf: context.motivation.map { $0.lowercased() })
        tagStrings.append(context.inferredIntent.rawValue.lowercased())
        tagStrings.append(contentsOf: semanticTags(for: context.inferredIntent))

        let matches = stories(for: tagStrings)
        let seed = storySelectionSeed(sessionCount: context.sessionCount)

        if !matches.isEmpty {
            return matches[seed % matches.count]
        }
        if context.sessionCount < 3 {
            return stories[seed % stories.count]
        }
        return nil
    }

    /// Story for home moment deck: always resolves to catalogue content when non-empty.
    static func storyCardForMomentDeck(context: ContextObject) -> StoryCard? {
        if let s = resolveStoryCard(for: context) { return s }
        guard !stories.isEmpty else { return nil }
        let seed = storySelectionSeed(sessionCount: context.sessionCount)
        return stories[seed % stories.count]
    }

    /// Other curated stories for detail exploration — prefers shared semantic tags, excludes the current title.
    static func relatedStoryCards(for current: StoryCard, limit: Int = 3) -> [StoryCard] {
        let others = stories.filter { $0.title != current.title }
        guard !others.isEmpty else { return [] }
        let currentTags = Set(current.semanticTags)
        let ranked: [(StoryCard, Int)] = others.map { story in
            let overlap = Set(story.semanticTags).intersection(currentTags).count
            return (story, overlap)
        }
        let sorted = ranked.sorted { lhs, rhs in
            if lhs.1 != rhs.1 { return lhs.1 > rhs.1 }
            return lhs.0.title < rhs.0.title
        }
        return Array(sorted.prefix(limit).map(\.0))
    }

    private static func storySelectionSeed(sessionCount: Int) -> Int {
        let weekday = Calendar.current.component(.weekday, from: Date())
        let hour = Calendar.current.component(.hour, from: Date())
        let slot: Int
        switch hour {
        case 5..<12:  slot = 0
        case 12..<17: slot = 1
        default:      slot = 2
        }
        return weekday * 7 + slot * 3 + sessionCount * 5
    }

    // MARK: Traditional Prayers (see `TraditionalPrayerCatalog`)

    static let traditionalPrayers: [TraditionalPrayerCard] = TraditionalPrayerCatalog.ambientTraditionalPrayers
}
