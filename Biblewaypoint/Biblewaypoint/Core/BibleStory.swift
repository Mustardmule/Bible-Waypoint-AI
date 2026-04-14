//
//  BibleStory.swift
//  Biblewaypoint — Curated narrative Bible stories (readable retellings + references).
//

import Foundation

struct BibleStory: Identifiable, Equatable, Hashable {
    let id: UUID
    let title: String
    let testament: Testament
    let book: String
    let chapterStart: Int
    let chapterEnd: Int?
    let verseStart: Int?
    let verseEnd: Int?
    let referenceDisplay: String
    let tagline: String
    let summary: String?
    let narrativeText: String
    let category: [String]
    let semanticTags: [String]
    let featured: Bool
    let displayOrder: Int
    let nextStoryId: UUID?
    let previousStoryId: UUID?

    enum Testament: String, Equatable, Hashable {
        case old = "Old"
        case new = "New"
    }

    init(
        id: UUID = UUID(),
        title: String,
        testament: Testament,
        book: String,
        chapterStart: Int,
        chapterEnd: Int? = nil,
        verseStart: Int? = nil,
        verseEnd: Int? = nil,
        referenceDisplay: String,
        tagline: String,
        summary: String? = nil,
        narrativeText: String,
        category: [String] = [],
        semanticTags: [String] = [],
        featured: Bool = false,
        displayOrder: Int = 0,
        nextStoryId: UUID? = nil,
        previousStoryId: UUID? = nil
    ) {
        self.id = id
        self.title = title
        self.testament = testament
        self.book = book
        self.chapterStart = chapterStart
        self.chapterEnd = chapterEnd
        self.verseStart = verseStart
        self.verseEnd = verseEnd
        self.referenceDisplay = referenceDisplay
        self.tagline = tagline
        self.summary = summary
        self.narrativeText = narrativeText
        self.category = category
        self.semanticTags = semanticTags
        self.featured = featured
        self.displayOrder = displayOrder
        self.nextStoryId = nextStoryId
        self.previousStoryId = previousStoryId
    }

    /// Maps to `StoryCard` / moment deck (preview = tagline; narrative = full curated retelling).
    func asStoryCard() -> StoryCard {
        StoryCard(
            title: title,
            tagline: tagline,
            narrativeText: narrativeText,
            scriptureRef: referenceDisplay,
            semanticTags: tagPoolForMatching
        )
    }

    /// Tags used for emotional / topic matching (lowercased semantic + category tokens).
    private var tagPoolForMatching: [String] {
        var tags = semanticTags.map { $0.lowercased() }
        tags.append(contentsOf: category.map { $0.lowercased() })
        return tags
    }
}
