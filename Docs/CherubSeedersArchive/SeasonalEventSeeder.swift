//
//  SeasonalEventSeeder.swift
//  BibleWaypoint
//
//  Service to seed seasonal biblical events for each month
//  Provides monthly scripture reflections for "Around This Time in Scripture"
//

import Foundation

/// Service to seed seasonal biblical events with their fixed content
final class SeasonalEventSeeder {
    static let shared = SeasonalEventSeeder()

    private init() {}

    /// Seed all seasonal events (one per month)
    /// Should be called after database setup
    func seedSeasonalEvents(seasonalEventsRepository: SeasonalEventsRepository) async throws {
        print("[SeasonalEventSeeder] 🌱 Starting to seed seasonal events...")

        var seededCount = 0
        // TODO: Future feature - will use skippedCount for metrics/reporting
        let skippedCount = 0
        var updatedCount = 0

        let seasonalEvents = getAllSeasonalEvents()

        for event in seasonalEvents {
            let existing = try seasonalEventsRepository.readByMonth(event.month)
            if let existingEvent = existing.first(where: { $0.eventTitle == event.eventTitle }) {
                // Update existing event
                try seasonalEventsRepository.update(event, dbId: existingEvent.id.uuidString)
                updatedCount += 1
                print("[SeasonalEventSeeder] 🔄 Updated seasonal event: \(event.eventTitle)")
            } else {
                // Create new event
                _ = try seasonalEventsRepository.create(event)
                seededCount += 1
                print("[SeasonalEventSeeder] ✅ Created seasonal event: \(event.eventTitle)")
            }
        }

        print("[SeasonalEventSeeder] ✅ Seeded \(seededCount) seasonal events (\(updatedCount) updated, \(skippedCount) already matched)")
    }

    /// Get all 12 monthly seasonal events
    private func getAllSeasonalEvents() -> [SeasonalEvent] {
        [
            createJanuaryEvent(),  // Jesus' Baptism
            createFebruaryEvent(), // The Transfiguration
            createMarchEvent(),    // Triumphal Entry
            createAprilEvent(),    // Israelites Prepare for Exodus
            createMayEvent(),      // The Ascension
            createJuneEvent(),     // Pentecost
            createJulyEvent(),     // Paul's Missionary Journey Begins
            createAugustEvent(),   // Peter's Vision
            createSeptemberEvent(),// Daniel in the Lion's Den
            createOctoberEvent(),  // The Prodigal Son
            createNovemberEvent(), // Birth of Isaac
            createDecemberEvent()  // Birth of Christ
        ]
    }

    private func createJanuaryEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 1,
            eventTitle: "Jesus' Baptism",
            summary: "In this season, Jesus stepped into the Jordan River to be baptized by John. Heaven opened, the Spirit descended like a dove, and God's voice declared, 'This is my Son, whom I love.'",
            scriptureRefs: ["Matthew 3:13-17", "Mark 1:9-11", "Luke 3:21-22"],
            reflectionPrompt: "How are you stepping into God's calling for your life this year? What does it mean to hear 'You are my beloved child'?",
            priority: 1
        )
    }

    private func createFebruaryEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 2,
            eventTitle: "The Transfiguration",
            summary: "Jesus took Peter, James, and John up a high mountain where He was transfigured before them. His face shone like the sun, and Moses and Elijah appeared, speaking of His coming departure.",
            scriptureRefs: ["Matthew 17:1-9", "Mark 9:2-8", "Luke 9:28-36"],
            reflectionPrompt: "What glimpses of God's glory are you experiencing in your daily life? How does this change how you face challenges?",
            priority: 1
        )
    }

    private func createMarchEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 3,
            eventTitle: "Jesus' Triumphal Entry",
            summary: "As Jesus approached Jerusalem, crowds welcomed Him with palm branches and shouts of 'Hosanna!' They recognized Him as Israel's promised King, though His kingdom would not be what they expected.",
            scriptureRefs: ["Matthew 21:1-11", "Mark 11:1-10", "Luke 19:28-40", "John 12:12-19"],
            reflectionPrompt: "What expectations do you have of Jesus and His kingdom? How might they need to be realigned with God's purposes?",
            priority: 1
        )
    }

    private func createAprilEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 4,
            eventTitle: "The Israelites Prepare for the Exodus",
            summary: "Around this time in Scripture, families in Egypt stood ready to move. Their sandals were strapped, their bread still unleavened. God was about to lead them out, not into comfort, but into freedom.",
            scriptureRefs: ["Exodus 12:11-14"],
            reflectionPrompt: "What habits or fears might God be calling you to step away from this season? Freedom often begins before we feel ready to move.",
            priority: 1
        )
    }

    private func createMayEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 5,
            eventTitle: "The Ascension",
            summary: "Forty days after His resurrection, Jesus ascended into heaven while His disciples watched. Angels promised His return, and the disciples were filled with joy and worship as they returned to Jerusalem.",
            scriptureRefs: ["Acts 1:1-11", "Luke 24:50-53"],
            reflectionPrompt: "How does Jesus' ascension and promised return affect your daily life and priorities? What hope does this give you?",
            priority: 1
        )
    }

    private func createJuneEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 6,
            eventTitle: "The Day of Pentecost",
            summary: "Fifty days after Passover, the Holy Spirit descended upon the disciples in Jerusalem. They spoke in other languages, and Peter proclaimed Jesus as Lord. Three thousand people were added to the church that day.",
            scriptureRefs: ["Acts 2:1-13", "Acts 2:14-41"],
            reflectionPrompt: "How is the Holy Spirit working in and through your life? Are you open to His power and leading?",
            priority: 1
        )
    }

    private func createJulyEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 7,
            eventTitle: "Paul's Missionary Journey Begins",
            summary: "The church in Antioch sent Paul and Barnabas to spread the gospel. Through the Spirit's leading, they traveled to Cyprus and Asia Minor, establishing churches and facing opposition from those who resisted the message.",
            scriptureRefs: ["Acts 13:1-12", "Acts 13:13-52"],
            reflectionPrompt: "How is God calling you to share your faith with others? What obstacles might you face in following His leading?",
            priority: 1
        )
    }

    private func createAugustEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 8,
            eventTitle: "Peter's Vision",
            summary: "While praying on a rooftop, Peter received a vision of unclean animals in a sheet, being told to eat. This vision prepared him to minister to Gentiles, showing that God's grace extends to all people.",
            scriptureRefs: ["Acts 10:9-16", "Acts 10:17-48"],
            reflectionPrompt: "Are there any 'unclean' people or groups that God might be calling you to reach out to? How does this vision challenge your understanding of God's love?",
            priority: 1
        )
    }

    private func createSeptemberEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 9,
            eventTitle: "Daniel in the Lion's Den",
            summary: "Despite a royal decree forbidding prayer to anyone but the king, Daniel continued his daily prayers. His faithfulness led to his arrest, but God protected him from the lions, demonstrating His power over earthly authorities.",
            scriptureRefs: ["Daniel 6:1-23"],
            reflectionPrompt: "What earthly authorities or cultural pressures challenge your faithfulness to God? How can you remain steadfast in your devotion?",
            priority: 1
        )
    }

    private func createOctoberEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 10,
            eventTitle: "The Prodigal Son",
            summary: "Jesus told the parable of a father with two sons. The younger demanded his inheritance and squandered it, but when he returned home in repentance, his father welcomed him with open arms and celebration.",
            scriptureRefs: ["Luke 15:11-32"],
            reflectionPrompt: "Which son in this parable do you most identify with? How does this story speak to God's heart of forgiveness and restoration?",
            priority: 1
        )
    }

    private func createNovemberEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 11,
            eventTitle: "The Birth of Isaac",
            summary: "In this season, God fulfilled His promise to Abraham and Sarah with the birth of Isaac. After years of waiting, laughter filled their tent as God proved faithful to His covenant promises.",
            scriptureRefs: ["Genesis 21:1-7", "Genesis 18:1-15"],
            reflectionPrompt: "What promises are you waiting for God to fulfill? How does faith look like in your season of waiting?",
            priority: 1
        )
    }

    private func createDecemberEvent() -> SeasonalEvent {
        SeasonalEvent(
            month: 12,
            eventTitle: "The Birth of Christ",
            summary: "The greatest gift arrived in the humblest setting. Angels announced good news of great joy - a Savior was born in Bethlehem. Shepherds worshiped, and wise men journeyed to honor the newborn King.",
            scriptureRefs: ["Luke 2:8-20", "Matthew 2:1-12"],
            reflectionPrompt: "How can you make room for Christ in your daily life this season? What gifts are you bringing to honor Jesus?",
            priority: 1
        )
    }
}
