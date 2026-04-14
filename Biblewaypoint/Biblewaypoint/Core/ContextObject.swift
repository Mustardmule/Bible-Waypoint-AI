//
//  ContextObject.swift
//  Biblewaypoint — V3 context passed to every FM and retrieval step
//

import Foundation

/// Merges onboarding, settings, session, evolution sketch, and inferred intent for generation.
struct ContextObject: Sendable {
    var motivation: [String]
    var emotionalTopics: [String]
    var scriptureFamiliarity: String
    var tonePreference: String
    var experienceDepth: String
    var seasonalEnabled: Bool
    var faithTradition: String
    /// Onboarding: brief | standard | relaxed
    var sessionLengthPreference: String
    var userInput: String
    var inferredIntent: WaypointIntent
    var sessionCount: Int
    var lastSessionInput: String?
    /// Rolling summary from `TraitEvolution` / profile JSON
    var evolutionSummary: String
    /// Set when the user continues from an active experience (not a fresh session)
    var priorReflection: String?
    var priorScripture: String?
    var priorUserInput: String?

    func asPromptContext() -> String {
        let motivationLine = motivation.isEmpty ? "(none)" : motivation.joined(separator: "; ")
        let topicsLine = emotionalTopics.isEmpty ? "(none)" : emotionalTopics.joined(separator: "; ")
        let last = lastSessionInput.map { $0 } ?? "(none)"
        var base = """
        Motivation: \(motivationLine)
        Topics / feelings: \(topicsLine)
        Scripture familiarity: \(scriptureFamiliarity)
        Tone preference: \(tonePreference)
        Experience depth: \(experienceDepth)
        Seasonal content enabled: \(seasonalEnabled)
        Faith tradition: \(faithTradition.isEmpty ? "not specified" : faithTradition)
        Typical session length: \(sessionLengthPreference)
        Inferred intent: \(inferredIntent.rawValue)
        Session count: \(sessionCount)
        Last session user input: \(last)
        Usage evolution: \(evolutionSummary)
        Current user message: \(userInput.isEmpty ? "(opening session)" : userInput)
        """
        if let prior = priorUserInput, !prior.isEmpty {
            base += "\nPrior message this session: \(prior)"
        }
        if let reflection = priorReflection, !reflection.isEmpty {
            base += "\nReflection already shown: \(reflection.prefix(300))"
        }
        if let scripture = priorScripture, !scripture.isEmpty {
            base += "\nPassage already offered: \(scripture)"
        }
        return base
    }
}

enum ContextBuilder {
    static func build(
        profile: WaypointUserProfile?,
        preferences: UserPreferences?,
        lastMoment: MomentRecord?,
        sessionMomentCount: Int,
        userInput: String,
        inferredIntent: WaypointIntent
    ) -> ContextObject {
        let motivations = profile.map { ProfileJSONCoding.decodeStrings($0.motivationsJSON) } ?? []
        let topics = profile.map { ProfileJSONCoding.decodeStrings($0.topicsJSON) } ?? []
        let familiarity = profile?.experienceLevelRaw ?? "beginner"
        let tone = preferences?.tone ?? "Gentle & Comforting"
        let depth = preferences?.experienceDepth ?? "Brief Moment"
        let seasonal = profile?.seasonalEnabled ?? true
        let tradition = profile?.faithTraditionRaw ?? ""
        let sessionLen = profile?.sessionLengthRaw ?? "standard"
        let evolution = profile.map { TraitEvolution.decode(from: $0.inferredTraitsJSON).summaryLine() }
            ?? "(no profile)"

        return ContextObject(
            motivation: motivations,
            emotionalTopics: topics,
            scriptureFamiliarity: familiarity,
            tonePreference: tone,
            experienceDepth: depth,
            seasonalEnabled: seasonal,
            faithTradition: tradition,
            sessionLengthPreference: sessionLen,
            userInput: userInput,
            inferredIntent: inferredIntent,
            sessionCount: sessionMomentCount,
            lastSessionInput: lastMoment?.userInputText,
            evolutionSummary: evolution
        )
    }
}
