//
//  BiblewaypointTests.swift
//

import Testing
@testable import Biblewaypoint

struct BiblewaypointTests {

    @Test func intentClassifier_detectsAnxiety() {
        let r = IntentClassifier.classify("I feel anxious about tomorrow")
        #expect(r.intent == .anxiety)
        #expect(r.confidence > 0.4)
    }

    @Test func intentClassifier_vagueInputLowConfidence() {
        let r = IntentClassifier.classify("help")
        #expect(IntentClassifier.isVagueInput("help"))
        #expect(r.confidence < 0.5)
    }

    @Test func contextBuilder_includesMotivation() {
        let profile = WaypointUserProfile(
            onboardingCompleted: true,
            motivationsJSON: ProfileJSONCoding.encodeStrings(["I need peace"]),
            topicsJSON: "[]",
            experienceLevelRaw: "beginner",
            faithTraditionRaw: "protestant",
            seasonalEnabled: true,
            sessionLengthRaw: "standard",
            inferredTraitsJSON: TraitEvolution.bootstrapJSON
        )
        let prefs = UserPreferences()
        let ctx = ContextBuilder.build(
            profile: profile,
            preferences: prefs,
            lastMoment: nil,
            sessionMomentCount: 3,
            userInput: "test",
            inferredIntent: .stress
        )
        #expect(ctx.motivation.contains("I need peace"))
        #expect(ctx.sessionCount == 3)
        #expect(ctx.asPromptContext().contains("test"))
    }

    @Test func homeInference_mapsOnboardingTopicsToIntent() {
        let griefProfile = WaypointUserProfile(
            onboardingCompleted: true,
            motivationsJSON: "[]",
            topicsJSON: ProfileJSONCoding.encodeStrings(["Grief & Loss"]),
            experienceLevelRaw: "beginner",
            faithTraditionRaw: "",
            seasonalEnabled: true,
            sessionLengthRaw: "standard",
            inferredTraitsJSON: TraitEvolution.bootstrapJSON
        )
        #expect(HomeContextInference.inferredIntentForDeck(profile: griefProfile, lastMoment: nil) == .grief)

        let peaceProfile = WaypointUserProfile(
            onboardingCompleted: true,
            motivationsJSON: ProfileJSONCoding.encodeStrings(["I need peace and comfort"]),
            topicsJSON: "[]",
            experienceLevelRaw: "beginner",
            faithTraditionRaw: "",
            seasonalEnabled: true,
            sessionLengthRaw: "standard",
            inferredTraitsJSON: TraitEvolution.bootstrapJSON
        )
        #expect(HomeContextInference.inferredIntentForDeck(profile: peaceProfile, lastMoment: nil) == .peace)
    }

    @Test func ambientStories_matchOnboardingTopicPhrases() {
        let tags = ["loyalty", "faithfulness"]
        let matches = AmbientContent.stories(for: tags)
        #expect(matches.contains { $0.title == "Ruth and Naomi" })
    }
}
