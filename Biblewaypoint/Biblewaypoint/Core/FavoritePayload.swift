//
//  FavoritePayload.swift
//  Biblewaypoint — encode/decode favorites + SwiftData helpers
//

import CryptoKit
import Foundation
import SwiftData

// MARK: - Kind

enum FavoriteKind: String, Codable {
    case deckGospel
    case deckScripture
    case deckPrayer
    case deckStory
    case deckSeasonal
    case experienceMoment
    case scriptureChapter
    case scriptureHighlight
}

// MARK: - Opening from the Favorites sheet

enum FavoriteDestination: Equatable {
    case gospel(GospelStory)
    case deckCard(MomentCard)
    case experience(ExperienceModel)
    case readScripture(bookName: String, chapter: Int)
}

// MARK: - Deck payloads (Codable)

struct DeckGospelPayload: Codable {
    var gospelStoryId: String
}

struct DeckScripturePayload: Codable {
    var title: String
    var body: String
    var reference: String
}

struct DeckPrayerPayload: Codable {
    var title: String
    var body: String
}

struct DeckStoryPayload: Codable {
    var title: String
    var preview: String
    var narrative: String
    var reference: String
}

struct DeckSeasonalPayload: Codable {
    var month: Int
    var title: String
    var subtitle: String
    var prompt: String
    var scriptureRef: String
}

struct ScriptureChapterPayload: Codable {
    var bookName: String
    var chapter: Int
    var translation: String
}

struct ScriptureVerseHighlightPayload: Codable {
    var bookName: String
    var chapter: Int
    var verse: Int
    var text: String
    var translation: String
}

// MARK: - Experience ↔ storable blocks

enum StorableExperienceBlock: Codable {
    case headline(String)
    case tagline(String)
    case reflection(String)
    case verse(reference: String, text: String)
    case prayer(String)
    case nextAction(String)

    init(from block: ExperienceBlock) {
        switch block {
        case .headline(let s): self = .headline(s)
        case .tagline(let s): self = .tagline(s)
        case .reflection(let s): self = .reflection(s)
        case .verse(let ref, let text): self = .verse(reference: ref, text: text)
        case .prayer(let s): self = .prayer(s)
        case .nextAction(let s): self = .nextAction(s)
        }
    }

    func toExperienceBlock() -> ExperienceBlock {
        switch self {
        case .headline(let s): return .headline(s)
        case .tagline(let s): return .tagline(s)
        case .reflection(let s): return .reflection(s)
        case .verse(let ref, let text): return .verse(reference: ref, text: text)
        case .prayer(let s): return .prayer(s)
        case .nextAction(let s): return .nextAction(s)
        }
    }
}

struct ExperienceMomentPayload: Codable {
    var blocks: [StorableExperienceBlock]
}

// MARK: - MomentCard helpers

extension MomentCard {
    /// Persisted favorites use the same string as `MomentCard.id`.
    var favoriteDedupeKey: String { id }

    func encodePayload() throws -> (kind: FavoriteKind, json: String) {
        let enc = JSONEncoder()
        switch self {
        case .gospel(let s):
            let p = DeckGospelPayload(gospelStoryId: s.id)
            return (.deckGospel, String(data: try enc.encode(p), encoding: .utf8)!)
        case .scripture(let title, let body, let ref):
            let p = DeckScripturePayload(title: title, body: body, reference: ref)
            return (.deckScripture, String(data: try enc.encode(p), encoding: .utf8)!)
        case .prayer(let title, let body):
            let p = DeckPrayerPayload(title: title, body: body)
            return (.deckPrayer, String(data: try enc.encode(p), encoding: .utf8)!)
        case .story(let title, let preview, let narrative, let ref):
            let p = DeckStoryPayload(title: title, preview: preview, narrative: narrative, reference: ref)
            return (.deckStory, String(data: try enc.encode(p), encoding: .utf8)!)
        case .seasonal(let c):
            let p = DeckSeasonalPayload(month: c.month, title: c.title, subtitle: c.subtitle, prompt: c.prompt, scriptureRef: c.scriptureRef)
            return (.deckSeasonal, String(data: try enc.encode(p), encoding: .utf8)!)
        }
    }

    static func decode(kind: FavoriteKind, json: String) throws -> MomentCard {
        guard let data = json.data(using: .utf8) else { throw FavoritePayloadError.invalidData }
        let dec = JSONDecoder()
        switch kind {
        case .deckGospel:
            let p = try dec.decode(DeckGospelPayload.self, from: data)
            guard let story = GospelCatalogue.story(id: p.gospelStoryId) else { throw FavoritePayloadError.missingGospel }
            return .gospel(story)
        case .deckScripture:
            let p = try dec.decode(DeckScripturePayload.self, from: data)
            return .scripture(title: p.title, body: p.body, reference: p.reference)
        case .deckPrayer:
            let p = try dec.decode(DeckPrayerPayload.self, from: data)
            return .prayer(title: p.title, body: p.body)
        case .deckStory:
            let p = try dec.decode(DeckStoryPayload.self, from: data)
            return .story(title: p.title, preview: p.preview, narrativeText: p.narrative, reference: p.reference)
        case .deckSeasonal:
            let p = try dec.decode(DeckSeasonalPayload.self, from: data)
            let card = SeasonalCard(month: p.month, title: p.title, subtitle: p.subtitle, prompt: p.prompt, scriptureRef: p.scriptureRef)
            return .seasonal(card)
        default:
            throw FavoritePayloadError.invalidData
        }
    }
}

// MARK: - Experience

extension ExperienceModel {
    func encodePayload() throws -> String {
        let p = ExperienceMomentPayload(blocks: blocks.map { StorableExperienceBlock(from: $0) })
        let data = try JSONEncoder().encode(p)
        return String(data: data, encoding: .utf8)!
    }

    static func decodePayload(_ json: String) throws -> ExperienceModel {
        guard let data = json.data(using: .utf8) else { throw FavoritePayloadError.invalidData }
        let p = try JSONDecoder().decode(ExperienceMomentPayload.self, from: data)
        return ExperienceModel(blocks: p.blocks.map { $0.toExperienceBlock() })
    }

    /// Stable key for replacing an existing favorite of the same content.
    func favoriteDedupeKey() -> String {
        guard let json = try? encodePayload() else { return "experience:\(UUID().uuidString)" }
        let digest = SHA256.hash(data: Data(json.utf8))
        let hex = digest.map { String(format: "%02x", $0) }.joined()
        return "experience:\(hex)"
    }

    var displayTitle: String {
        for b in blocks {
            if case .headline(let t) = b, !t.isEmpty { return t }
            if case .reflection(let t) = b, !t.isEmpty { return String(t.prefix(80)) }
        }
        return "Your moment"
    }

    var displaySubtitle: String {
        scriptureReference.isEmpty ? "" : scriptureReference
    }
}

// MARK: - Decode FavoriteItem → destination

enum FavoritePayloadError: Error {
    case invalidData
    case missingGospel
}

extension FavoriteItem {
    func resolveDestination() -> FavoriteDestination? {
        guard let kind = FavoriteKind(rawValue: kind) else { return nil }
        switch kind {
        case .deckGospel, .deckScripture, .deckPrayer, .deckStory, .deckSeasonal:
            guard let card = try? MomentCard.decode(kind: kind, json: payloadJSON) else { return nil }
            return .deckCard(card)
        case .experienceMoment:
            guard let model = try? ExperienceModel.decodePayload(payloadJSON) else { return nil }
            return .experience(model)
        case .scriptureChapter:
            guard let data = payloadJSON.data(using: .utf8),
                  let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let bookName = obj["bookName"] as? String,
                  let chapter = obj["chapter"] as? Int else { return nil }
            return .readScripture(bookName: bookName, chapter: chapter)
        case .scriptureHighlight:
            guard let data = payloadJSON.data(using: .utf8),
                  let p = try? JSONDecoder().decode(ScriptureVerseHighlightPayload.self, from: data) else { return nil }
            return .readScripture(bookName: p.bookName, chapter: p.chapter)
        }
    }
}

// MARK: - Persistence

enum FavoriteActions {
    static func existingFavorite(dedupeKey: String, context: ModelContext) -> FavoriteItem? {
        let key = dedupeKey
        let fd = FetchDescriptor<FavoriteItem>(
            predicate: #Predicate { $0.dedupeKey == key }
        )
        return try? context.fetch(fd).first
    }

    static func toggleDeckCard(_ card: MomentCard, context: ModelContext) throws {
        let key = card.favoriteDedupeKey
        if let existing = existingFavorite(dedupeKey: key, context: context) {
            context.delete(existing)
            return
        }
        let (kind, json) = try card.encodePayload()
        let item = FavoriteItem(
            dedupeKey: key,
            kind: kind.rawValue,
            title: card.title,
            subtitle: card.preview.prefix(280).description + (card.preview.count > 280 ? "…" : ""),
            payloadJSON: json
        )
        context.insert(item)
    }

    static func toggleExperience(_ model: ExperienceModel, context: ModelContext) throws {
        let key = model.favoriteDedupeKey()
        if let existing = existingFavorite(dedupeKey: key, context: context) {
            context.delete(existing)
            return
        }
        let json = try model.encodePayload()
        let item = FavoriteItem(
            dedupeKey: key,
            kind: FavoriteKind.experienceMoment.rawValue,
            title: model.displayTitle,
            subtitle: model.displaySubtitle,
            payloadJSON: json
        )
        context.insert(item)
    }

    static func toggleScriptureChapter(
        bookName: String,
        chapter: Int,
        translation: String,
        context: ModelContext
    ) throws {
        let key = scriptureDedupeKey(bookName: bookName, chapter: chapter, translation: translation)
        if let existing = existingFavorite(dedupeKey: key, context: context) {
            context.delete(existing)
            return
        }
        let p = ScriptureChapterPayload(bookName: bookName, chapter: chapter, translation: translation)
        let json = String(data: try JSONEncoder().encode(p), encoding: .utf8)!
        let item = FavoriteItem(
            dedupeKey: key,
            kind: FavoriteKind.scriptureChapter.rawValue,
            title: "\(bookName) \(chapter)",
            subtitle: translation.uppercased(),
            payloadJSON: json
        )
        context.insert(item)
    }

    static func scriptureDedupeKey(bookName: String, chapter: Int, translation: String) -> String {
        "read:\(bookName):\(chapter):\(translation)"
    }

    static func isScriptureChapterSaved(
        bookName: String,
        chapter: Int,
        translation: String,
        context: ModelContext
    ) -> Bool {
        existingFavorite(dedupeKey: scriptureDedupeKey(bookName: bookName, chapter: chapter, translation: translation), context: context) != nil
    }

    // MARK: - Verse Highlights

    static func verseHighlightDedupeKey(bookName: String, chapter: Int, verse: Int, translation: String) -> String {
        "highlight:\(bookName):\(chapter):\(verse):\(translation)"
    }

    static func toggleVerseHighlight(
        bookName: String,
        chapter: Int,
        verse: Int,
        text: String,
        translation: String,
        context: ModelContext
    ) throws {
        let key = verseHighlightDedupeKey(bookName: bookName, chapter: chapter, verse: verse, translation: translation)
        if let existing = existingFavorite(dedupeKey: key, context: context) {
            context.delete(existing)
            return
        }
        let p = ScriptureVerseHighlightPayload(bookName: bookName, chapter: chapter, verse: verse, text: text, translation: translation)
        let json = String(data: try JSONEncoder().encode(p), encoding: .utf8)!
        let snippet = text.count > 120 ? String(text.prefix(120)) + "…" : text
        let item = FavoriteItem(
            dedupeKey: key,
            kind: FavoriteKind.scriptureHighlight.rawValue,
            title: "\(bookName) \(chapter):\(verse)",
            subtitle: snippet,
            payloadJSON: json
        )
        context.insert(item)
    }

    /// Returns the set of verse numbers highlighted in a given chapter.
    static func highlightedVerseNumbers(
        bookName: String,
        chapter: Int,
        translation: String,
        context: ModelContext
    ) -> Set<Int> {
        let kindRaw = FavoriteKind.scriptureHighlight.rawValue
        let fd = FetchDescriptor<FavoriteItem>(
            predicate: #Predicate { $0.kind == kindRaw }
        )
        guard let items = try? context.fetch(fd) else { return [] }
        let chapterPrefix = "highlight:\(bookName):\(chapter):"
        var result = Set<Int>()
        for item in items {
            guard item.dedupeKey.hasPrefix(chapterPrefix) else { continue }
            // key format: "highlight:<book>:<chapter>:<verse>:<translation>"
            let tail = String(item.dedupeKey.dropFirst(chapterPrefix.count))
            if let verseNum = Int(tail.components(separatedBy: ":").first ?? "") {
                result.insert(verseNum)
            }
        }
        return result
    }
}
