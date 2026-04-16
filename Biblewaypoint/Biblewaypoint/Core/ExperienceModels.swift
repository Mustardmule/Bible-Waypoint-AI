//
//  ExperienceModels.swift
//

import Foundation

// MARK: - Block-based experience (PRD)

enum ExperienceBlock: Equatable {
    /// Primary title for curated / ambient content (e.g. “Prepared for you” cards).
    case headline(String)
    /// Secondary line under the title (card subtitle / tagline).
    case tagline(String)
    case reflection(String)
    case verse(reference: String, text: String)
    case prayer(String)
    case nextAction(String)
}

struct ExperienceModel: Equatable {
    var blocks: [ExperienceBlock]

    init(blocks: [ExperienceBlock]) {
        self.blocks = blocks
    }

    /// Preserves previous call sites: reflection → verse → optional prayer → action.
    init(reflection: String, scriptureText: String, scriptureReference: String, prayer: String, actionStep: String) {
        var b: [ExperienceBlock] = [
            .reflection(reflection),
            .verse(reference: scriptureReference, text: scriptureText),
        ]
        if !prayer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            b.append(.prayer(prayer))
        }
        b.append(.nextAction(actionStep))
        self.blocks = b
    }

    var reflection: String {
        for b in blocks {
            if case .reflection(let t) = b { return t }
            if case .headline(let t) = b { return t }
        }
        return ""
    }

    var scriptureText: String {
        for b in blocks {
            if case .verse(_, let text) = b { return text }
        }
        return ""
    }

    var scriptureReference: String {
        for b in blocks {
            if case .verse(let ref, _) = b { return ref }
        }
        return ""
    }

    var prayer: String {
        for b in blocks {
            if case .prayer(let t) = b { return t }
        }
        return ""
    }

    var actionStep: String {
        for b in blocks {
            if case .nextAction(let t) = b { return t }
        }
        return ""
    }
}

/// Staged generation UX (V3 UX doc).
enum GenerationStage: Equatable, Sendable {
    case understanding
    case retrieving
    case composing

    /// Single-screen loading copy; tied to real pipeline phases in `ExperienceComposer.composeExperienceV3`.
    var loadingStatusLine: String {
        switch self {
        case .understanding:
            return "Understanding what you're going through…"
        case .retrieving:
            return "Finding scripture that fits…"
        case .composing:
            return "Preparing your moment…"
        }
    }
}

enum LiquidAppState: Equatable {
    case onboarding(step: Int)
    case idle
    case listening
    /// Multi-turn prelude on home (1...3) with system prompt to show user.
    case homePrelude(turn: Int, prompt: String)
    case acknowledging(loading: Bool, text: String)
    case generating(GenerationStage)
    case experience(ExperienceModel)
}
