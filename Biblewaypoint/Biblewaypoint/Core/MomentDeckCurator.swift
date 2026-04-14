//
//  MomentDeckCurator.swift
//  Biblewaypoint — Builds the home MomentDeck card list from static content + user context.
//

import Foundation

enum MomentDeckCurator {

    /// Returns 4 cards ordered: gospel first, then scripture, prayer, story.
    /// Content evolves with time of day and user intent over sessions.
    static func curate(context: ContextObject) -> [MomentCard] {
        var cards: [MomentCard] = []

        // 1. Gospel card — always first, matched to intent when possible
        if let gospel = gospelCard(for: context) {
            cards.append(.gospel(gospel))
        }

        // 2. Scripture card — from seasonal or emotional mapping
        if let scripture = scriptureCard(for: context) {
            cards.append(scripture)
        }

        // 3. Prayer card — time-of-day or intent matched
        if let prayer = prayerCard(for: context) {
            cards.append(prayer)
        }

        // 4. Story card — narrative matched to profile
        if let story = storyCard(for: context) {
            cards.append(story)
        }

        return cards
    }

    // MARK: Gospel

    private static func intentKey(_ context: ContextObject) -> String {
        context.inferredIntent.rawValue
    }

    private static func gospelCard(for context: ContextObject) -> GospelStory? {
        let all = GospelCatalogue.all
        guard !all.isEmpty else { return nil }

        let intent = intentKey(context)

        // Try to match a story whose semantic tags overlap with the user's intent
        let matched = all.filter { $0.semanticTags.contains(intent) }

        // Pick from matched pool (or full catalogue) using day-of-year rotation
        let pool = matched.isEmpty ? all : matched
        let day = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        return pool[day % pool.count]
    }

    // MARK: Scripture

    private static func scriptureCard(for context: ContextObject) -> MomentCard? {
        let intent = intentKey(context)
        let baseSlot = timeSlot()
        let weekday = Calendar.current.component(.weekday, from: Date())
        let rotated = (baseSlot.rawValue + weekday - 1) % 3
        let slot = TimeSlot(rawValue: rotated) ?? baseSlot

        let entry = scriptureByIntent[intent] ?? scriptureByIntent["unknown"]!
        let (title, body, reference) = pickBySlot(entries: entry, slot: slot)
        return .scripture(title: title, body: body, reference: reference)
    }

    // MARK: Prayer

    private static func prayerCard(for context: ContextObject) -> MomentCard? {
        let slot = timeSlot()
        let intent = intentKey(context)
        let weekday = Calendar.current.component(.weekday, from: Date())

        let ids = TraditionalPrayerCatalog.momentDeckPrayersByIntent[intent]
            ?? TraditionalPrayerCatalog.momentDeckPrayersByIntent["unknown"]!
        let intentEnum = WaypointIntent(rawValue: intent) ?? .unknown
        let ordinal = WaypointIntent.allCases.firstIndex(of: intentEnum) ?? 0
        let idx = (weekday + slot.rawValue * 4 + ordinal) % ids.count
        let (title, body) = TraditionalPrayerCatalog.momentTuple(for: ids[idx])
        return .prayer(title: title, body: body)
    }

    // MARK: Story

    private static func storyCard(for context: ContextObject) -> MomentCard? {
        guard let story = AmbientContent.storyCardForMomentDeck(context: context) else { return nil }
        return .story(
            title: story.title,
            preview: story.tagline,
            narrativeText: story.narrativeText,
            reference: story.scriptureRef
        )
    }

    // MARK: Helpers

    private enum TimeSlot: Int {
        case morning = 0, afternoon = 1, evening = 2
    }

    private static func timeSlot() -> TimeSlot {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12:  return .morning
        case 12..<17: return .afternoon
        default:      return .evening
        }
    }

    private static func pickBySlot<T>(entries: [T], slot: TimeSlot) -> T {
        entries[min(slot.rawValue, entries.count - 1)]
    }

    // MARK: Static content tables

    // (title, body, reference) per slot [morning, afternoon, evening]
    private static let scriptureByIntent: [String: [(String, String, String)]] = [
        "anxiety": [
            ("When It Gets Heavy",
             "Come to me, all who are weary and burdened, and I will give you rest. Take my yoke upon you and learn from me.",
             "Matthew 11:28-29"),
            ("Cast Your Anxiety",
             "Cast all your anxiety on him because he cares for you.",
             "1 Peter 5:7"),
            ("Be Still",
             "Be still, and know that I am God.",
             "Psalm 46:10")
        ],
        "grief": [
            ("Blessed Are Those Who Mourn",
             "Blessed are those who mourn, for they will be comforted.",
             "Matthew 5:4"),
            ("Close to the Brokenhearted",
             "The Lord is close to the brokenhearted and saves those who are crushed in spirit.",
             "Psalm 34:18"),
            ("He Will Wipe Every Tear",
             "He will wipe every tear from their eyes. There will be no more death or mourning or crying or pain.",
             "Revelation 21:4")
        ],
        "peace": [
            ("Midday Reset",
             "Lord, I pause here in the middle of everything. Help me release what I cannot control and trust you with what remains.",
             "Philippians 4:6-7"),
            ("A Peace Beyond Understanding",
             "And the peace of God, which transcends all understanding, will guard your hearts and your minds in Christ Jesus.",
             "Philippians 4:7"),
            ("He Gives Rest",
             "He makes me lie down in green pastures, he leads me beside quiet waters, he refreshes my soul.",
             "Psalm 23:2-3")
        ],
        "purpose": [
            ("Trust His Path",
             "Trust in the Lord with all your heart and lean not on your own understanding; in all your ways submit to him, and he will make your paths straight.",
             "Proverbs 3:5-6"),
            ("Plans to Prosper",
             "For I know the plans I have for you, declares the Lord, plans to prosper you and not to harm you, plans to give you hope and a future.",
             "Jeremiah 29:11"),
            ("Transformed",
             "Do not conform to the pattern of this world, but be transformed by the renewing of your mind.",
             "Romans 12:2")
        ],
        "gratitude": [
            ("Enter His Gates",
             "Enter his gates with thanksgiving and his courts with praise; give thanks to him and praise his name.",
             "Psalm 100:4"),
            ("Whatever You Do",
             "And whatever you do, whether in word or deed, do it all in the name of the Lord Jesus, giving thanks to God the Father through him.",
             "Colossians 3:17"),
            ("Give Thanks",
             "Give thanks in all circumstances; for this is God’s will for you in Christ Jesus.",
             "1 Thessalonians 5:18")
        ],
        "guidance": [
            ("The Lord Establishes",
             "In their hearts humans plan their course, but the Lord establishes their steps.",
             "Proverbs 16:9"),
            ("Wisdom",
             "If any of you lacks wisdom, you should ask God, who gives generously to all without finding fault, and it will be given to you.",
             "James 1:5"),
            ("Teach Me",
             "Show me your ways, Lord, teach me your paths.",
             "Psalm 25:4")
        ],
        "doubt": [
            ("Help My Unbelief",
             "I do believe; help me overcome my unbelief!",
             "Mark 9:24"),
            ("Why So Downcast",
             "Why, my soul, are you downcast? Why so disturbed within me? Put your hope in God.",
             "Psalm 42:11"),
            ("Come Reason",
             "Come now, let us settle the matter, says the Lord.",
             "Isaiah 1:18")
        ],
        "stress": [
            ("When It Gets Heavy",
             "Come to me, all who are weary and burdened, and I will give you rest. Take my yoke upon you and learn from me.",
             "Matthew 11:28-29"),
            ("Cast Your Anxiety",
             "Cast all your anxiety on him because he cares for you.",
             "1 Peter 5:7"),
            ("Underneath",
             "The eternal God is your refuge, and underneath are the everlasting arms.",
             "Deuteronomy 33:27")
        ],
        "unknown": [
            ("When It Gets Heavy",
             "Come to me, all who are weary and burdened, and I will give you rest. Take my yoke upon you and learn from me.",
             "Matthew 11:28-29"),
            ("You Are Not Alone",
             "For I am the Lord your God who takes hold of your right hand and says to you, Do not fear; I will help you.",
             "Isaiah 41:13"),
            ("New Every Morning",
             "Because of the Lord's great love we are not consumed, for his compassions never fail. They are new every morning.",
             "Lamentations 3:22-23")
        ]
    ]
}
