//
//  SeasonalPrayerSeeder.swift
//  BibleWaypoint
//
//  Service to seed seasonal prayers (Advent, Christmas, Lent, Easter, Pentecost)
//  These are fixed prayers for each liturgical season
//

import Foundation

/// Service to seed seasonal prayers with their fixed text
final class SeasonalPrayerSeeder {
    static let shared = SeasonalPrayerSeeder()

    private init() {}

    /// Seed all seasonal prayers
    /// Should be called after database setup
    func seedSeasonalPrayers(prayerRepository: PrayerRepository) async throws {
        print("[SeasonalPrayerSeeder] 🌱 Starting to seed seasonal prayers...")

        var seededCount = 0
        var skippedCount = 0
        var updatedCount = 0

        let seasonalPrayers = getAllSeasonalPrayers()

        for prayer in seasonalPrayers {
            let existing = try prayerRepository.readAll()
            if let existingPrayer = existing.first(where: { $0.title.caseInsensitiveCompare(prayer.title) == .orderedSame }) {
                var mergedPrayer = existingPrayer
                let combinedTags = Array(Set(existingPrayer.tags + prayer.tags))
                mergedPrayer.tags = combinedTags
                mergedPrayer.body = prayer.body
                if prayer.featured && !existingPrayer.featured {
                    mergedPrayer.featured = true
                }
                if (existingPrayer.shortSummary?.isEmpty ?? true), let summary = prayer.shortSummary {
                    mergedPrayer.shortSummary = summary
                }
                if mergedPrayer.timeOfDay == nil, let timeOfDay = prayer.timeOfDay {
                    mergedPrayer.timeOfDay = timeOfDay
                }
                if mergedPrayer.scriptureRefs == nil, let refs = prayer.scriptureRefs {
                    mergedPrayer.scriptureRefs = refs
                }

                if mergedPrayer != existingPrayer {
                    try prayerRepository.update(mergedPrayer, dbId: existingPrayer.id.uuidString)
                    updatedCount += 1
                    print("[SeasonalPrayerSeeder] 🔄 Updated seasonal prayer: \(mergedPrayer.title)")
                } else {
                    skippedCount += 1
                    print("[SeasonalPrayerSeeder] ⏭️ Skipped existing seasonal prayer: \(prayer.title)")
                }
            } else {
                _ = try prayerRepository.create(prayer)
                seededCount += 1
                print("[SeasonalPrayerSeeder] ✅ Created seasonal prayer: \(prayer.title)")
            }
        }

        print("[SeasonalPrayerSeeder] ✅ Seeded \(seededCount) seasonal prayers (\(updatedCount) updated, \(skippedCount) already matched)")
    }

    /// Get all seasonal prayers with their text
    private func getAllSeasonalPrayers() -> [Prayer] {
        [
            createAdventPrayer(),
            createChristmasPrayer(),
            createLentPrayer(),
            createEasterPrayer(),
            createPentecostPrayer()
        ]
    }

    private func seasonalTagVariants(for label: String) -> [String] {
        var tags: [String] = []

        func appendUnique(_ value: String) {
            let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !trimmed.isEmpty, !tags.contains(trimmed) else { return }
            tags.append(trimmed)
        }

        appendUnique(label)
        appendUnique(label.lowercased())

        let sanitized = label
            .replacingOccurrences(of: "(", with: "")
            .replacingOccurrences(of: ")", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        appendUnique(sanitized)
        appendUnique(sanitized.lowercased())

        appendUnique("Seasonal")
        appendUnique("seasonal")

        return tags
    }

    private func createAdventPrayer() -> Prayer {
        Prayer(
            title: "Advent Prayer of Hope",
            tags: PrayerType.tagVariants(for: PrayerType.Seasonal.advent),
            body: """
            Heavenly Father,

            In this season of Advent, we wait with expectation and hope.
            As we prepare for the coming of Your Son,
            open our hearts to receive Him anew.

            Help us to see beyond the busyness and preparations
            to the deeper meaning of this holy time.
            May we be people of watchful waiting,
            ready to welcome Christ into our lives.

            Give us patience in our waiting,
            joy in our anticipation,
            and faith in Your perfect timing.

            Come, Lord Jesus, come.

            Amen.
            """,
            timeOfDay: "morning",
            shortSummary: "A prayer of hopeful waiting and preparation during the Advent season, focusing on Christ's coming.",
            scriptureRefs: ["Psalm 25:4-5", "Psalm 27:14", "Isaiah 40:31"]
        )
    }

    private func createChristmasPrayer() -> Prayer {
        Prayer(
            title: "Christmas Prayer of Joy",
            tags: PrayerType.tagVariants(for: PrayerType.Seasonal.christmas),
            body: """
            Almighty God,

            On this holy night, we celebrate the birth of Your Son,
            Jesus Christ, our Lord and Savior.

            Thank You for the gift of Your Son,
            born in humble circumstances,
            yet bringing the greatest joy to the world.

            As we gather with loved ones and share this season of celebration,
            help us to remember the true meaning of Christmas:
            love, peace, and goodwill to all people.

            May the joy of Christ's birth fill our hearts
            and overflow into acts of kindness and generosity.

            In Jesus' name, Amen.
            """,
            timeOfDay: "evening",
            shortSummary: "A prayer celebrating the joy and wonder of Christ's birth during the Christmas season.",
            scriptureRefs: ["Psalm 100", "Luke 2:8-14", "Psalm 150"]
        )
    }

    private func createLentPrayer() -> Prayer {
        Prayer(
            title: "Lenten Prayer of Repentance",
            tags: PrayerType.tagVariants(for: PrayerType.Seasonal.lent),
            body: """
            Merciful Lord,

            In this holy season of Lent,
            we turn our hearts toward repentance and renewal.

            As we journey with Jesus toward the cross,
            help us to examine our lives,
            confess our sins,
            and seek Your forgiveness.

            Give us the courage to let go of that which separates us from You,
            and the strength to embrace the path of righteousness.

            May this time of fasting and prayer
            draw us closer to Your heart
            and prepare us for the celebration of resurrection.

            Through Jesus Christ our Lord, Amen.
            """,
            timeOfDay: "midday",
            shortSummary: "A prayer of repentance and spiritual renewal during the Lenten season of reflection.",
            scriptureRefs: ["Psalm 51:10-12", "Psalm 32:5", "Joel 2:12-13"]
        )
    }

    private func createEasterPrayer() -> Prayer {
        Prayer(
            title: "Easter Prayer of Resurrection",
            tags: PrayerType.tagVariants(for: PrayerType.Seasonal.easter),
            body: """
            Glorious Lord of Life,

            We praise You for the victory of Easter morning,
            when death was defeated and life triumphed!

            Thank You for the resurrection of Jesus Christ,
            our risen Savior, who conquered the grave
            and opened the way to eternal life.

            As we celebrate this season of new life,
            fill us with the hope and joy of resurrection.
            May we live each day in the power of Christ's victory,
            sharing the good news of salvation with others.

            Help us to experience the transformative power
            of Your resurrection life in our daily walk.

            Alleluia! Christ is risen indeed!

            Amen.
            """,
            featured: true,
            timeOfDay: "morning",
            shortSummary: "A triumphant prayer celebrating Christ's resurrection and the hope of eternal life.",
            scriptureRefs: ["Psalm 118:24", "1 Corinthians 15:55-57", "Psalm 16:10"]
        )
    }

    private func createPentecostPrayer() -> Prayer {
        Prayer(
            title: "Pentecost Prayer of the Spirit",
            tags: PrayerType.tagVariants(for: PrayerType.Seasonal.pentecost),
            body: """
            Holy Spirit, Divine Comforter,

            We thank You for the gift of Your Holy Spirit,
            poured out upon the Church at Pentecost.

            As the disciples were filled with fire and power,
            fill us anew with Your presence and anointing.

            Empower us to be bold witnesses of Jesus Christ,
            to speak Your truth with courage and love,
            and to serve others with compassion and grace.

            Unite Your Church in purpose and mission,
            that we may be a light in the darkness
            and salt in a world that needs Your saving power.

            Come, Holy Spirit, and renew the face of the earth.

            Amen.
            """,
            timeOfDay: "midday",
            shortSummary: "A prayer invoking the Holy Spirit's power and presence during the season of Pentecost.",
            scriptureRefs: ["Acts 2:1-4", "Psalm 104:30", "John 14:26"]
        )
    }
}
