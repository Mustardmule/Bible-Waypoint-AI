//
//  BibleScriptureReader.swift
//  Biblewaypoint — loads bundled KJV (BibleSeed.json) and WEB (per-book JSON)
//

import Foundation

/// Canonical row for book list UI.
struct BibleCatalogEntry: Identifiable, Hashable {
    var id: String { name }
    let name: String
    let category: String
    let chapterCount: Int
    let testament: BibleTestament
}

enum BibleTestament: String {
    case old
    case new
}

enum BibleScriptureReaderError: Error {
    case missingBundledFile(String)
    case bookNotFound(String)
    case chapterNotFound(Int)
    case webSlugNotFound(String)
}

enum BibleScriptureReader {

    private static var kjvCache: BibleKJVRoot?
    private static let kjvLock = NSLock()

    /// Maps display name (as in KJV JSON) → WEB bundle filename without extension.
    private static let webSlugByBookName: [String: String] = [
        "Genesis": "genesis", "Exodus": "exodus", "Leviticus": "leviticus", "Numbers": "numbers",
        "Deuteronomy": "deuteronomy", "Joshua": "joshua", "Judges": "judges", "Ruth": "ruth",
        "1 Samuel": "1samuel", "2 Samuel": "2samuel", "1 Kings": "1kings", "2 Kings": "2kings",
        "1 Chronicles": "1chronicles", "2 Chronicles": "2chronicles", "Ezra": "ezra", "Nehemiah": "nehemiah",
        "Esther": "esther", "Job": "job", "Psalms": "psalms", "Proverbs": "proverbs", "Ecclesiastes": "ecclesiastes",
        "Song of Solomon": "songofsolomon", "Isaiah": "isaiah", "Jeremiah": "jeremiah", "Lamentations": "lamentations",
        "Ezekiel": "ezekiel", "Daniel": "daniel", "Hosea": "hosea", "Joel": "joel", "Amos": "amos",
        "Obadiah": "obadiah", "Jonah": "jonah", "Micah": "micah", "Nahum": "nahum", "Habakkuk": "habakkuk",
        "Zephaniah": "zephaniah", "Haggai": "haggai", "Zechariah": "zechariah", "Malachi": "malachi",
        "Matthew": "matthew", "Mark": "mark", "Luke": "luke", "John": "john", "Acts": "acts",
        "Romans": "romans", "1 Corinthians": "1corinthians", "2 Corinthians": "2corinthians", "Galatians": "galatians",
        "Ephesians": "ephesians", "Philippians": "philippians", "Colossians": "colossians",
        "1 Thessalonians": "1thessalonians", "2 Thessalonians": "2thessalonians", "1 Timothy": "1timothy",
        "2 Timothy": "2timothy", "Titus": "titus", "Philemon": "philemon", "Hebrews": "hebrews", "James": "james",
        "1 Peter": "1peter", "2 Peter": "2peter", "1 John": "1john", "2 John": "2john", "3 John": "3john",
        "Jude": "jude", "Revelation": "revelation",
    ]

    // MARK: - Public API

    static func catalogEntries() throws -> [BibleCatalogEntry] {
        let root = try loadKJVRoot()
        return root.books.enumerated().map { index, book in
            BibleCatalogEntry(
                name: book.name,
                category: Self.category(forBookNamed: book.name),
                chapterCount: book.chapters.count,
                testament: index < 39 ? .old : .new
            )
        }
    }

    static func verses(translation: String, bookName: String, chapter: Int) throws -> [(verse: Int, text: String)] {
        let key = normalizeTranslationKey(translation)
        if key == "WEB" {
            return try webVerses(bookName: bookName, chapter: chapter)
        }
        return try kjvVerses(bookName: bookName, chapter: chapter)
    }

    // MARK: - KJV

    private static func loadKJVRoot() throws -> BibleKJVRoot {
        kjvLock.lock()
        defer { kjvLock.unlock() }
        if let kjvCache { return kjvCache }
        guard let url = Bundle.main.url(forResource: "BibleSeed", withExtension: "json", subdirectory: "Scripture/KJV")
                ?? Bundle.main.url(forResource: "BibleSeed", withExtension: "json") else {
            throw BibleScriptureReaderError.missingBundledFile("BibleSeed.json")
        }
        let data = try Data(contentsOf: url)
        let root = try JSONDecoder().decode(BibleKJVRoot.self, from: data)
        kjvCache = root
        return root
    }

    private static func kjvVerses(bookName: String, chapter: Int) throws -> [(verse: Int, text: String)] {
        let root = try loadKJVRoot()
        guard let book = root.books.first(where: { $0.name.caseInsensitiveCompare(bookName) == .orderedSame }) else {
            throw BibleScriptureReaderError.bookNotFound(bookName)
        }
        guard let ch = book.chapters.first(where: { $0.n == chapter }) else {
            throw BibleScriptureReaderError.chapterNotFound(chapter)
        }
        return ch.verses
            .map { (verse: $0.v, text: Self.stripLeadingParagraphSymbolFromKJV($0.t)) }
            .sorted { $0.verse < $1.verse }
    }

    /// `BibleSeed.json` encodes paragraph breaks with a leading pilcrow (¶, U+00B6); strip for display.
    private static func stripLeadingParagraphSymbolFromKJV(_ text: String) -> String {
        var s = text
        while s.first == "¶" {
            s.removeFirst()
            while s.first?.isWhitespace == true { s.removeFirst() }
        }
        return s
    }

    // MARK: - WEB

    private struct WEBToken: Decodable {
        var type: String
        var chapterNumber: Int?
        var verseNumber: Int?
        var value: String?
    }

    private static func webVerses(bookName: String, chapter: Int) throws -> [(verse: Int, text: String)] {
        guard let slug = webSlugByBookName[bookName] else {
            throw BibleScriptureReaderError.webSlugNotFound(bookName)
        }
        guard let url = Bundle.main.url(forResource: slug, withExtension: "json", subdirectory: "Scripture/WEB")
                ?? Bundle.main.url(forResource: slug, withExtension: "json") else {
            throw BibleScriptureReaderError.missingBundledFile("\(slug).json")
        }
        let data = try Data(contentsOf: url)
        let tokens = try JSONDecoder().decode([WEBToken].self, from: data)
        var map: [Int: String] = [:]
        for t in tokens where t.type == "paragraph text" {
            guard let c = t.chapterNumber, c == chapter, let v = t.verseNumber, let text = t.value else { continue }
            let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
            if let existing = map[v] {
                map[v] = existing + " " + trimmed
            } else {
                map[v] = trimmed
            }
        }
        return map.keys.sorted().compactMap { v in
            guard let t = map[v] else { return nil }
            return (verse: v, text: t)
        }
    }

    // MARK: - Helpers

    private static func normalizeTranslationKey(_ raw: String) -> String {
        let u = raw.uppercased()
        if u == "KJB" { return "KJV" }
        if u == "NIV" || u == "ESV" || u == "NLT" { return "KJV" }
        return u
    }

    private static func category(forBookNamed name: String) -> String {
        switch name {
        case "Genesis", "Exodus", "Leviticus", "Numbers", "Deuteronomy": return "Law"
        case "Joshua", "Judges", "Ruth", "1 Samuel", "2 Samuel", "1 Kings", "2 Kings", "1 Chronicles", "2 Chronicles", "Ezra", "Nehemiah", "Esther":
            return "History"
        case "Job", "Psalms", "Proverbs", "Ecclesiastes", "Song of Solomon": return "Poetry"
        case "Isaiah", "Jeremiah", "Lamentations", "Ezekiel", "Daniel": return "Major Prophets"
        case "Hosea", "Joel", "Amos", "Obadiah", "Jonah", "Micah", "Nahum", "Habakkuk", "Zephaniah", "Haggai", "Zechariah", "Malachi":
            return "Minor Prophets"
        case "Matthew", "Mark", "Luke", "John": return "Gospels"
        case "Acts": return "History"
        case "Romans", "1 Corinthians", "2 Corinthians", "Galatians", "Ephesians", "Philippians", "Colossians",
            "1 Thessalonians", "2 Thessalonians", "1 Timothy", "2 Timothy", "Titus", "Philemon":
            return "Pauline Epistles"
        case "Hebrews", "James", "1 Peter", "2 Peter", "1 John", "2 John", "3 John", "Jude": return "General Epistles"
        case "Revelation": return "Prophecy"
        default: return "Scripture"
        }
    }
}
