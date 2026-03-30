//
//  BibleKJVSeedModels.swift
//  Biblewaypoint — matches ContentAssets/Scripture/KJV/BibleSeed.json
//

import Foundation

struct BibleKJVRoot: Codable {
    var meta: BibleKJVMeta
    var books: [BibleKJVBook]
}

struct BibleKJVMeta: Codable {
    var translation: String
    var source: String?
    var verseCount: Int?
    var sha256: String?
}

struct BibleKJVBook: Codable {
    var name: String
    var abbr: String
    var chapters: [BibleKJVChapter]
}

struct BibleKJVChapter: Codable {
    var n: Int
    var verses: [BibleKJVVerse]
}

struct BibleKJVVerse: Codable {
    var v: Int
    var t: String
}
