//
//  VerseSnippets.swift
//  Biblewaypoint — verse text lookup backed by the bundled KJV
//

import Foundation

enum VerseSnippets {

    /// Returns verse text for a reference string like "Philippians 4:6-7" or "Psalms 23:4".
    /// Fast-path: checks the in-memory cache first, then parses from KJV JSON, then falls back.
    static func text(for reference: String) -> String {
        if let cached = cache[reference] { return cached }
        if let live = lookupFromKJV(reference) {
            cache[reference] = live
            return live
        }
        return "Open your Bible to read \(reference)."
    }

    // MARK: - In-memory cache (pre-seeded with common references)

    private static var cache: [String: String] = [
        "Philippians 4:6-7": "Be careful for nothing; but in every thing by prayer and supplication with thanksgiving let your requests be made known unto God. And the peace of God, which passeth all understanding, shall keep your hearts and minds through Christ Jesus.",
        "John 14:27": "Peace I leave with you, my peace I give unto you: not as the world giveth, give I unto you. Let not your heart be troubled, neither let it be afraid.",
        "Isaiah 26:3": "Thou wilt keep him in perfect peace, whose mind is stayed on thee: because he trusteth in thee.",
        "Matthew 11:28": "Come unto me, all ye that labour and are heavy laden, and I will give you rest.",
        "Psalms 23:4": "Yea, though I walk through the valley of the shadow of death, I will fear no evil: for thou art with me; thy rod and thy staff they comfort me.",
        "Isaiah 41:10": "Fear thou not; for I am with thee: be not dismayed; for I am thy God: I will strengthen thee; yea, I will help thee; yea, I will uphold thee with the right hand of my righteousness.",
        "Proverbs 3:5-6": "Trust in the LORD with all thine heart; and lean not unto thine own understanding. In all thy ways acknowledge him, and he shall direct thy paths.",
        "Jeremiah 29:11": "For I know the thoughts that I think toward you, saith the LORD, thoughts of peace, and not of evil, to give you an expected end.",
        "Romans 8:28": "And we know that all things work together for good to them that love God, to them who are the called according to his purpose.",
        "Psalms 34:18": "The LORD is nigh unto them that are of a broken heart; and saveth such as be of a contrite spirit.",
        "2 Timothy 1:7": "For God hath not given us the spirit of fear; but of power, and of love, and of a sound mind.",
        "Psalms 46:1": "God is our refuge and strength, a very present help in trouble.",
        "Romans 15:13": "Now the God of hope fill you with all joy and peace in believing, that ye may abound in hope, through the power of the Holy Ghost.",
        "Lamentations 3:22-23": "It is of the LORD's mercies that we are not consumed, because his compassions fail not. They are new every morning: great is thy faithfulness.",
        "1 John 1:9": "If we confess our sins, he is faithful and just to forgive us our sins, and to cleanse us from all unrighteousness.",
        "Colossians 3:15": "And let the peace of God rule in your hearts, to the which also ye are called in one body; and be ye thankful.",
        "Psalms 27:1": "The LORD is my light and my salvation; whom shall I fear? the LORD is the strength of my life; of whom shall I be afraid?",
        "Joshua 1:9": "Have not I commanded thee? Be strong and of a good courage; be not afraid, neither be thou dismayed: for the LORD thy God is with thee whithersoever thou goest.",
        "Matthew 5:4": "Blessed are they that mourn: for they shall be comforted.",
        "Psalms 103:12": "As far as the east is from the west, so far hath he removed our transgressions from us.",
        "Isaiah 40:31": "But they that wait upon the LORD shall renew their strength; they shall mount up with wings as eagles; they shall run, and not be weary; and they shall walk, and not faint.",
        "Philippians 4:13": "I can do all things through Christ which strengtheneth me.",
        "James 1:5": "If any of you lack wisdom, let him ask of God, that giveth to all men liberally, and upbraideth not; and it shall be given him.",
        "Psalms 119:105": "Thy word is a lamp unto my feet, and a light unto my path.",
        "Romans 12:2": "And be not conformed to this world: but be ye transformed by the renewing of your mind, that ye may prove what is that good, and acceptable, and perfect, will of God.",
        "Ephesians 4:32": "And be ye kind one to another, tenderhearted, forgiving one another, even as God for Christ's sake hath forgiven you.",
        "Psalms 42:11": "Why art thou cast down, O my soul? and why art thou disquieted within me? hope thou in God: for I shall yet praise him, who is the health of my countenance, and my God.",
        "Hebrews 11:1": "Now faith is the substance of things hoped for, the evidence of things not seen.",
        "1 Thessalonians 5:18": "In every thing give thanks: for this is the will of God in Christ Jesus concerning you.",
        "Psalms 100:4": "Enter into his gates with thanksgiving, and into his courts with praise: be thankful unto him, and bless his name.",
        "Revelation 21:4": "And God shall wipe away all tears from their eyes; and there shall be no more death, neither sorrow, nor crying, neither shall there be any more pain: for the former things are passed away.",
        "2 Corinthians 1:3-4": "Blessed be God, even the Father of our Lord Jesus Christ, the Father of mercies, and the God of all comfort; Who comforteth us in all our tribulation.",
        "Psalms 55:22": "Cast thy burden upon the LORD, and he shall sustain thee: he shall never suffer the righteous to be moved.",
        "Isaiah 43:2": "When thou passest through the waters, I will be with thee; and through the rivers, they shall not overflow thee.",
        "Psalms 91:4": "He shall cover thee with his feathers, and under his wings shalt thou trust: his truth shall be thy shield and buckler.",
        "Numbers 6:24-26": "The LORD bless thee, and keep thee: The LORD make his face shine upon thee, and be gracious unto thee: The LORD lift up his countenance upon thee, and give thee peace.",
        "Ephesians 6:10": "Finally, my brethren, be strong in the Lord, and in the power of his might.",
        "2 Corinthians 12:9": "And he said unto me, My grace is sufficient for thee: for my strength is made perfect in weakness.",
        "Psalms 28:7": "The LORD is my strength and my shield; my heart trusted in him, and I am helped: therefore my heart greatly rejoiceth; and with my song will I praise him.",
        "Micah 7:18": "Who is a God like unto thee, that pardoneth iniquity, and passeth by the transgression of the remnant of his heritage?",
        "Luke 23:34": "Then said Jesus, Father, forgive them; for they know not what they do.",
        "Psalms 25:9": "The meek will he guide in judgment: and the meek will he teach his way.",
        "Isaiah 30:21": "And thine ears shall hear a word behind thee, saying, This is the way, walk ye in it.",
        "James 5:14-15": "Is any sick among you? let him call for the elders of the church; and let them pray over him, anointing him with oil in the name of the Lord: And the prayer of faith shall save the sick.",
        "Psalms 103:3": "Who forgiveth all thine iniquities; who healeth all thy diseases.",
        "Jeremiah 17:14": "Heal me, O LORD, and I shall be healed; save me, and I shall be saved: for thou art my praise.",
        "Isaiah 53:5": "But he was wounded for our transgressions, he was bruised for our iniquities: the chastisement of our peace was upon him; and with his stripes we are healed.",
        "Colossians 3:14": "And above all these things put on charity, which is the bond of perfectness.",
        "Ephesians 5:25": "Husbands, love your wives, even as Christ also loved the church, and gave himself for it.",
        "1 Corinthians 13:4-7": "Charity suffereth long, and is kind; charity envieth not; charity vaunteth not itself, is not puffed up.",
        "Genesis 2:24": "Therefore shall a man leave his father and his mother, and shall cleave unto his wife: and they shall be one flesh.",
        "Psalms 127:3": "Lo, children are an heritage of the LORD: and the fruit of the womb is his reward.",
        "Colossians 3:23": "And whatsoever ye do, do it heartily, as to the Lord, and not unto men.",
        "Proverbs 16:3": "Commit thy works unto the LORD, and thy thoughts shall be established.",
        "Isaiah 43:19": "Behold, I will do a new thing; now it shall spring forth; shall ye not know it?",
        "2 Corinthians 5:17": "Therefore if any man be in Christ, he is a new creature: old things are passed away; behold, all things are become new.",
        "Philippians 3:13-14": "Brethren, I count not myself to have apprehended: but this one thing I do, forgetting those things which are behind, and reaching forth unto those things which are before.",
        "Daniel 6:22": "My God hath sent his angel, and hath shut the lions' mouths, that they have not hurt me.",
        "Acts 2:17": "And it shall come to pass in the last days, saith God, I will pour out of my Spirit upon all flesh.",
        "Luke 15:20": "And he arose, and came to his father. But when he was yet a great way off, his father saw him, and had compassion, and ran, and fell on his neck, and kissed him.",
    ]

    // MARK: - Live KJV lookup

    /// Parses a reference like "Philippians 4:6-7" or "Psalms 23:4" from the bundled KJV.
    private static func lookupFromKJV(_ reference: String) -> String? {
        guard let (book, chapter, verseStart, verseEnd) = parseReference(reference) else { return nil }
        guard let verses = try? BibleScriptureReader.verses(translation: "KJV", bookName: book, chapter: chapter) else { return nil }
        let range = verseStart...(verseEnd ?? verseStart)
        let matched = verses.filter { range.contains($0.verse) }.sorted { $0.verse < $1.verse }
        guard !matched.isEmpty else { return nil }
        return matched.map { $0.text }.joined(separator: " ")
    }

    /// Parses "Book Chapter:Verse" or "Book Chapter:VerseStart-VerseEnd".
    /// Handles multi-word book names like "1 Corinthians" and "Song of Solomon".
    private static func parseReference(_ ref: String) -> (book: String, chapter: Int, verseStart: Int, verseEnd: Int?)? {
        // Split on last colon to separate book+chapter from verse
        guard let colonRange = ref.range(of: ":", options: .backwards) else { return nil }
        let bookChapterPart = String(ref[ref.startIndex..<colonRange.lowerBound]).trimmingCharacters(in: .whitespaces)
        let versePart = String(ref[colonRange.upperBound...]).trimmingCharacters(in: .whitespaces)

        // Split verse part on "-" for ranges
        let verseParts = versePart.components(separatedBy: "-")
        guard let verseStart = Int(verseParts[0].trimmingCharacters(in: .whitespaces)) else { return nil }
        let verseEnd = verseParts.count > 1 ? Int(verseParts[1].trimmingCharacters(in: .whitespaces)) : nil

        // Split book+chapter on last space to get chapter number
        guard let lastSpace = bookChapterPart.range(of: " ", options: .backwards) else { return nil }
        let bookName = String(bookChapterPart[bookChapterPart.startIndex..<lastSpace.lowerBound])
        guard let chapter = Int(String(bookChapterPart[lastSpace.upperBound...])) else { return nil }

        // Normalize common book name variants
        let normalizedBook = normalizeBookName(bookName)
        return (normalizedBook, chapter, verseStart, verseEnd)
    }

    private static func normalizeBookName(_ name: String) -> String {
        switch name.lowercased() {
        case "psalm", "psalms": return "Psalms"
        case "song of solomon", "song of songs": return "Song of Solomon"
        case "1 samuel", "i samuel": return "1 Samuel"
        case "2 samuel", "ii samuel": return "2 Samuel"
        case "1 kings", "i kings": return "1 Kings"
        case "2 kings", "ii kings": return "2 Kings"
        case "1 chronicles", "i chronicles": return "1 Chronicles"
        case "2 chronicles", "ii chronicles": return "2 Chronicles"
        case "1 corinthians", "i corinthians": return "1 Corinthians"
        case "2 corinthians", "ii corinthians": return "2 Corinthians"
        case "1 thessalonians", "i thessalonians": return "1 Thessalonians"
        case "2 thessalonians", "ii thessalonians": return "2 Thessalonians"
        case "1 timothy", "i timothy": return "1 Timothy"
        case "2 timothy", "ii timothy": return "2 Timothy"
        case "1 peter", "i peter": return "1 Peter"
        case "2 peter", "ii peter": return "2 Peter"
        case "1 john", "i john": return "1 John"
        case "2 john", "ii john": return "2 John"
        case "3 john", "iii john": return "3 John"
        default:
            // Title-case first letter of each word
            return name.split(separator: " ")
                .map { $0.prefix(1).uppercased() + $0.dropFirst().lowercased() }
                .joined(separator: " ")
        }
    }

    // MARK: - Whole chapters & chapter ranges (deck story cards)

    /// KJV text for a reference: verse ranges use existing lookup; refs without a colon load whole chapter(s), e.g. `Daniel 6`, `Ruth 1-4`.
    static func passageTextExpanded(for rawReference: String) -> String {
        let ref = rawReference
            .replacingOccurrences(of: "\u{2013}", with: "-")
            .replacingOccurrences(of: "\u{2014}", with: "-")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        guard !ref.isEmpty else { return "Open your Bible to read this passage." }

        let direct = text(for: ref)
        if !direct.hasPrefix("Open your Bible") { return direct }

        guard !ref.contains(":") else { return direct }

        guard let parsed = parseBookAndChapterRange(ref) else { return direct }

        let maxChapters = 8
        let span = parsed.chapterEnd - parsed.chapterStart + 1
        let endChapter = span > maxChapters ? parsed.chapterStart + maxChapters - 1 : parsed.chapterEnd
        var sections: [String] = []
        for ch in parsed.chapterStart...endChapter {
            guard let block = loadFormattedChapter(book: parsed.book, chapter: ch) else { continue }
            sections.append(block)
        }
        if sections.isEmpty {
            return direct
        }
        var out = sections.joined(separator: "\n\n")
        if span > maxChapters {
            out += "\n\n— Showing first \(maxChapters) chapters of this range. Open Read for the full book."
        }
        return out
    }

    private struct BookChapterRange {
        let book: String
        let chapterStart: Int
        let chapterEnd: Int
    }

    /// Parses `"Daniel 6"`, `"1 Samuel 17"`, or `"Ruth 1-4"` (no verse segment).
    private static func parseBookAndChapterRange(_ ref: String) -> BookChapterRange? {
        let parts = ref.split(separator: " ", omittingEmptySubsequences: true).map(String.init)
        guard parts.count >= 2 else { return nil }
        let last = parts.last!
        if last.contains("-") {
            let chParts = last.split(separator: "-").map { String($0).trimmingCharacters(in: .whitespaces) }
            guard chParts.count == 2, let a = Int(chParts[0]), let b = Int(chParts[1]), a > 0, b >= a else { return nil }
            let bookPart = parts.dropLast().joined(separator: " ")
            let book = normalizeBookName(bookPart)
            return BookChapterRange(book: book, chapterStart: a, chapterEnd: b)
        }
        guard let ch = Int(last), ch > 0 else { return nil }
        let bookPart = parts.dropLast().joined(separator: " ")
        let book = normalizeBookName(bookPart)
        return BookChapterRange(book: book, chapterStart: ch, chapterEnd: ch)
    }

    private static func loadFormattedChapter(book: String, chapter: Int) -> String? {
        guard let verses = try? BibleScriptureReader.verses(translation: "KJV", bookName: book, chapter: chapter),
              !verses.isEmpty else { return nil }
        let body = verses.map { "\($0.verse) \($0.text)" }.joined(separator: "\n")
        return "Chapter \(chapter)\n\n\(body)"
    }
}
