//
//  IntentClassifier.swift
//  Biblewaypoint — lightweight keyword intent + confidence
//

import Foundation

enum IntentClassifier {

    struct Result: Sendable {
        let intent: WaypointIntent
        /// 0...1 — low when input is too short or ambiguous.
        let confidence: Double
    }

    static func classify(_ userInput: String) -> Result {
        let t = userInput.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let words = t.split { $0.isWhitespace || $0.isNewline }
        let wordCount = words.count

        if t.isEmpty {
            return Result(intent: .unknown, confidence: 0)
        }

        var best: WaypointIntent = .unknown
        var score = 0

        func keywordHit(_ keywords: [String], intent: WaypointIntent, weight: Int = 1) {
            for k in keywords where t.contains(k) {
                best = intent
                score += weight
            }
        }

        keywordHit(["grief", "grieving", "loss", "died", "death", "mourning"], intent: .grief, weight: 2)
        keywordHit(["anxious", "anxiety", "worried", "worry", "panic", "fear", "afraid", "nervous"], intent: .anxiety, weight: 2)
        keywordHit(["grateful", "gratitude", "thankful", "thanks", "blessed"], intent: .gratitude, weight: 2)
        keywordHit(["doubt", "doubting", "skeptic", "unsure about faith"], intent: .doubt, weight: 2)
        keywordHit(["purpose", "meaning", "why am i", "calling"], intent: .purpose, weight: 2)
        keywordHit(["direction", "guidance", "decide", "decision", "what should i"], intent: .guidance, weight: 2)
        keywordHit(["overwhelm", "overwhelmed", "stressed", "heavy", "too much", "struggling", "struggle"], intent: .stress, weight: 2)
        keywordHit(["peace", "calm", "rest", "quiet my heart"], intent: .peace, weight: 2)

        if score == 0 {
            keywordHit(["help", "hurting", "hard", "sad", "bad"], intent: .stress, weight: 1)
        }

        let baseConfidence: Double
        if best == .unknown {
            baseConfidence = 0.25
        } else {
            baseConfidence = min(1.0, 0.45 + Double(score) * 0.12)
        }

        let lengthPenalty: Double = wordCount < 3 ? 0.35 : (wordCount < 6 ? 0.15 : 0)
        let confidence = max(0, min(1, baseConfidence - lengthPenalty))

        let intent: WaypointIntent = score == 0 ? .unknown : best
        return Result(intent: intent, confidence: confidence)
    }

    /// True when clarification / follow-up should be considered.
    static func isVagueInput(_ userInput: String) -> Bool {
        let t = userInput.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let words = t.split { $0.isWhitespace || $0.isNewline }
        if words.count <= 2 { return true }
        let vagueOnly = Set(["help", "hi", "hello", "hey", "sad", "bad", "ugh", "idk", "dunno"])
        if words.count <= 3, vagueOnly.contains(t) || t == "i need help" || t == "pray for me" {
            return true
        }
        return false
    }
}
