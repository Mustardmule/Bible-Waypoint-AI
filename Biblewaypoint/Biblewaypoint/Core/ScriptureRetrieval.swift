//
//  ScriptureRetrieval.swift
//  Biblewaypoint — ranked local retrieval (composer v2)
//

import Foundation

enum ScriptureRetrieval {

    /// Picks up to `maxCount` distinct passages from the prayer-type pool with simple scoring.
    static func rankedPassages(
        userInput: String,
        prayerTypeKey: String,
        maxCount: Int = 2,
        preferPrayerPsalms: Bool
    ) -> [(reference: String, text: String)] {
        var refs = PrayerTypeToScripture.getReferences(for: prayerTypeKey)
        if refs.isEmpty { refs = PrayerTypeToScripture.getReferences(for: "Peace") }
        if refs.isEmpty {
            return [fallbackPassage()]
        }

        let seed = stableHash(userInput + prayerTypeKey)
        let scored = refs.enumerated().map { index, ref -> (ScriptureReference, Int) in
            var score = 0
            if preferPrayerPsalms && ref.isDirectPrayer { score += 4 }
            let lower = userInput.lowercased()
            if lower.contains(ref.book.lowercased()) { score += 3 }
            if lower.contains("psalm") && ref.book == "Psalms" { score += 2 }
            // Deterministic variety so sessions don't always pick the same first row
            score += Int((seed >> UInt64(index % 5)) & 3)
            return (ref, score)
        }
        .sorted { lhs, rhs in
            if lhs.1 != rhs.1 { return lhs.1 > rhs.1 }
            return lhs.0.reference < rhs.0.reference
        }

        var seen = Set<String>()
        var out: [(String, String)] = []
        for (ref, _) in scored {
            guard !seen.contains(ref.reference) else { continue }
            var verse = VerseSnippets.text(for: ref.reference)
            if verse.hasPrefix("Open your Bible") { continue }
            seen.insert(ref.reference)
            out.append((ref.reference, verse))
            if out.count >= maxCount { break }
        }

        if out.isEmpty {
            return [fallbackPassage()]
        }
        return out
    }

    private static func fallbackPassage() -> (reference: String, text: String) {
        let ref = "Matthew 11:28"
        return (ref, VerseSnippets.text(for: ref))
    }

    private static func stableHash(_ s: String) -> UInt64 {
        var h: UInt64 = 14_695_981_039_346_656_037
        for b in s.utf8 {
            h ^= UInt64(b)
            h &*= 1_099_511_628_211
        }
        return h
    }
}
