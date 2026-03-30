//
//  TraditionalPrayerSeeder.swift
//  BibleWaypoint
//
//  Service to seed traditional prayers (Lord's Prayer, Apostles' Creed, etc.)
//  These are fixed prayers that don't need to be generated from Scripture
//

import Foundation

/// Service to seed traditional prayers with their fixed text
final class TraditionalPrayerSeeder {
    static let shared = TraditionalPrayerSeeder()

    private init() {}

    /// Seed all traditional prayers
    /// Should be called after database setup
    func seedTraditionalPrayers(prayerRepository: PrayerRepository) async throws {
        print("[TraditionalPrayerSeeder] 🌱 Starting to seed traditional prayers...")

        var seededCount = 0
        var skippedCount = 0
        var updatedCount = 0

        let traditionalPrayers = getAllTraditionalPrayers()

        for prayer in traditionalPrayers {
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
                    print("[TraditionalPrayerSeeder] 🔄 Updated traditional prayer: \(mergedPrayer.title)")
                } else {
                    skippedCount += 1
                    print("[TraditionalPrayerSeeder] ⏭️ Skipped existing traditional prayer: \(prayer.title)")
                }
            } else {
                _ = try prayerRepository.create(prayer)
                seededCount += 1
                print("[TraditionalPrayerSeeder] ✅ Created traditional prayer: \(prayer.title)")
            }
        }

        print("[TraditionalPrayerSeeder] ✅ Seeded \(seededCount) traditional prayers (\(updatedCount) updated, \(skippedCount) already matched)")
    }

    /// Get all traditional prayers with their text
    private func getAllTraditionalPrayers() -> [Prayer] {
        // Mark some prayers as featured for the carousel
        var prayers = [
            createLordsPrayer(),      // featured: true
            createApostlesCreed(),    // featured: true
            createHailMary(),         // featured: true
            createGloryBe(),          // NOT featured
            createOurFather(),        // NOT featured
            createDivineMercy(),      // NOT featured
            createSerenityPrayer(),   // NOT featured
            createRosary()           // NOT featured
        ]

        // Add some more traditional prayers as non-featured
        prayers.append(contentsOf: [
            createNiceneCreed(),
            createJesusPrayer(),
            createBenedictus(),
            createMagnificat()
        ])

        return prayers
    }

    private func traditionalTagVariants(for label: String) -> [String] {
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

        appendUnique("Traditional")
        appendUnique("traditional")

        return tags
    }

    private func createLordsPrayer() -> Prayer {
        Prayer(
            title: "The Lord's Prayer",
            tags: PrayerType.tagVariants(for: PrayerType.Traditional.lordsPrayer),
            body: """
            Our Father, who art in heaven,
            hallowed be thy name;
            thy kingdom come,
            thy will be done;
            on earth as it is in heaven.

            Give us this day our daily bread.
            And forgive us our trespasses,
            as we forgive those who trespass against us.
            And lead us not into temptation;
            but deliver us from evil.

            For thine is the kingdom,
            the power and the glory,
            for ever and ever.
            Amen.
            """,
            featured: true,
            timeOfDay: "morning",
            shortSummary: "The prayer Jesus taught his disciples, covering worship, provision, forgiveness, and guidance."
        )
    }

    private func createApostlesCreed() -> Prayer {
        Prayer(
            title: "The Apostles' Creed",
            tags: PrayerType.tagVariants(for: PrayerType.Traditional.apostlesCreed),
            body: """
            I believe in God,
            the Father almighty,
            Creator of heaven and earth,
            and in Jesus Christ, his only Son, our Lord,
            who was conceived by the Holy Spirit,
            born of the Virgin Mary,
            suffered under Pontius Pilate,
            was crucified, died and was buried;
            he descended into hell;
            on the third day he rose again from the dead;
            he ascended into heaven,
            and is seated at the right hand of God the Father almighty;
            from there he will come to judge the living and the dead.

            I believe in the Holy Spirit,
            the holy catholic Church,
            the communion of saints,
            the forgiveness of sins,
            the resurrection of the body,
            and life everlasting.
            Amen.
            """,
            featured: true,
            shortSummary: "The fundamental statement of Christian faith, summarizing core beliefs about God, Jesus, and the Church."
        )
    }

    private func createHailMary() -> Prayer {
        Prayer(
            title: "Hail Mary",
            tags: PrayerType.tagVariants(for: PrayerType.Traditional.hailMary),
            body: """
            Hail Mary, full of grace,
            the Lord is with thee.
            Blessed art thou amongst women,
            and blessed is the fruit of thy womb, Jesus.

            Holy Mary, Mother of God,
            pray for us sinners,
            now and at the hour of our death.
            Amen.
            """,
            featured: true,
            shortSummary: "A beautiful Marian prayer honoring Mary and asking for her intercession."
        )
    }

    private func createGloryBe() -> Prayer {
        Prayer(
            title: "Glory Be",
            tags: PrayerType.tagVariants(for: PrayerType.Traditional.gloryBe),
            body: """
            Glory be to the Father,
            and to the Son,
            and to the Holy Spirit.
            As it was in the beginning,
            is now, and ever shall be,
            world without end.
            Amen.
            """,
            timeOfDay: "evening",
            shortSummary: "A short doxology praising the Trinity and affirming God's eternal nature."
        )
    }

    private func createOurFather() -> Prayer {
        Prayer(
            title: "Our Father (Alternative)",
            tags: PrayerType.tagVariants(for: PrayerType.Traditional.ourFather),
            body: """
            Our Father who art in heaven,
            Hallowed be thy name.
            Thy kingdom come.
            Thy will be done on earth as it is in heaven.

            Give us this day our daily bread,
            and forgive us our trespasses,
            as we forgive those who trespass against us;
            and lead us not into temptation,
            but deliver us from evil.

            Amen.
            """,
            timeOfDay: "morning",
            shortSummary: "A traditional version of the Lord's Prayer used in many Christian traditions."
        )
    }

    private func createDivineMercy() -> Prayer {
        Prayer(
            title: "Divine Mercy Chaplet",
            tags: PrayerType.tagVariants(for: PrayerType.Traditional.divineMercy),
            body: """
            Opening Prayer:
            You expired, Jesus, but the source of life gushed forth for souls,
            and the ocean of mercy opened up for the whole world.
            O Fount of Life, unfathomable Divine Mercy,
            envelop the whole world and empty Yourself out upon us.

            Main Prayer (repeated on each bead):
            Eternal Father, I offer you the Body and Blood,
            Soul and Divinity of Your Dearly Beloved Son,
            Our Lord, Jesus Christ,
            in atonement for our sins and those of the whole world.

            For the sake of His sorrowful Passion,
            have mercy on us and on the whole world.

            Closing Prayer:
            Holy God, Holy Mighty One, Holy Immortal One,
            have mercy on us and on the whole world.
            """,
            timeOfDay: "evening",
            shortSummary: "A powerful prayer for mercy revealed to St. Faustina, focusing on God's infinite mercy."
        )
    }

    private func createSerenityPrayer() -> Prayer {
        Prayer(
            title: "The Serenity Prayer",
            tags: PrayerType.tagVariants(for: PrayerType.Traditional.serenityPrayer),
            body: """
            God, grant me the serenity
            to accept the things I cannot change,
            courage to change the things I can,
            and wisdom to know the difference.

            Living one day at a time,
            enjoying one moment at a time;
            accepting hardships as the pathway to peace;
            taking, as He did, this sinful world
            as it is, not as I would have it;
            trusting that He will make all things right
            if I surrender to His Will;
            that I may be reasonably happy in this life
            and supremely happy with Him
            forever in the next.
            Amen.
            """,
            timeOfDay: "midday",
            shortSummary: "A prayer for acceptance, courage, and wisdom in facing life's challenges."
        )
    }

    private func createRosary() -> Prayer {
        Prayer(
            title: "The Rosary",
            tags: PrayerType.tagVariants(for: PrayerType.Traditional.rosary),
            body: """
            The Rosary is a Scripture-based prayer. It begins with the Apostles' Creed, followed by the Our Father, three Hail Marys, and a Glory Be. Then the five decades follow, each consisting of:

            1. One Our Father
            2. Ten Hail Marys
            3. One Glory Be
            4. One Fatima Prayer (optional)

            The traditional mysteries are:
            • Joyful Mysteries (Mondays and Saturdays)
            • Sorrowful Mysteries (Tuesdays and Fridays)
            • Glorious Mysteries (Wednesdays and Sundays)
            • Luminous Mysteries (Thursdays)

            The Rosary concludes with the Hail Holy Queen prayer.
            """,
            timeOfDay: "morning",
            shortSummary: "A meditative prayer method using beads to contemplate the life of Christ through Scripture."
        )
    }

    private func createNiceneCreed() -> Prayer {
        Prayer(
            title: "The Nicene Creed",
            tags: traditionalTagVariants(for: "Nicene Creed"),
            body: """
            I believe in one God,
            the Father almighty,
            maker of heaven and earth,
            of all things visible and invisible.

            I believe in one Lord Jesus Christ,
            the Only Begotten Son of God,
            born of the Father before all ages.
            God from God, Light from Light,
            true God from true God,
            begotten, not made, consubstantial with the Father;
            through him all things were made.
            For us men and for our salvation
            he came down from heaven,
            and by the Holy Spirit was incarnate of the Virgin Mary,
            and became man.

            For our sake he was crucified under Pontius Pilate,
            he suffered death and was buried,
            and rose again on the third day
            in accordance with the Scriptures.
            He ascended into heaven
            and is seated at the right hand of the Father.
            He will come again in glory
            to judge the living and the dead
            and his kingdom will have no end.

            I believe in the Holy Spirit, the Lord, the giver of life,
            who proceeds from the Father and the Son,
            who with the Father and the Son is adored and glorified,
            who has spoken through the prophets.

            I believe in one, holy, catholic and apostolic Church.
            I confess one Baptism for the forgiveness of sins
            and I look forward to the resurrection of the dead
            and the life of the world to come.
            Amen.
            """,
            shortSummary: "The fundamental statement of Christian faith established at the Council of Nicaea, affirming core doctrines about God, Jesus, and the Church."
        )
    }

    private func createJesusPrayer() -> Prayer {
        Prayer(
            title: "The Jesus Prayer",
            tags: traditionalTagVariants(for: "Jesus Prayer"),
            body: """
            Lord Jesus Christ, Son of God,
            have mercy on me, a sinner.

            (Repeat as often as desired)
            """,
            shortSummary: "A simple, repetitive prayer used in Eastern Christianity to center the mind and heart on Jesus."
        )
    }

    private func createBenedictus() -> Prayer {
        Prayer(
            title: "Benedictus (Song of Zechariah)",
            tags: traditionalTagVariants(for: "Benedictus"),
            body: """
            Blessed be the Lord, the God of Israel;
            he has come to his people and set them free.
            He has raised up for us a mighty savior,
            born of the house of his servant David.

            Through his holy prophets he promised of old
            that he would save us from our enemies,
            from the hands of all who hate us.
            He promised to show mercy to our fathers
            and to remember his holy covenant.

            This was the oath he swore to our father Abraham:
            to set us free from the hands of our enemies,
            free to worship him without fear,
            holy and righteous in his sight
            all the days of our life.

            You, my child, shall be called the prophet of the Most High;
            for you will go before the Lord to prepare his way,
            to give his people knowledge of salvation
            by the forgiveness of their sins.

            In the tender compassion of our God
            the dawn from on high shall break upon us,
            to shine on those who dwell in darkness and the shadow of death,
            and to guide our feet into the way of peace.

            Glory to the Father, and to the Son, and to the Holy Spirit:
            as it was in the beginning, is now, and will be for ever. Amen.
            """,
            shortSummary: "Zechariah's prophetic song of praise upon the birth of his son John the Baptist, foretelling the coming Messiah.",
            scriptureRefs: ["Luke 1:68-79"]
        )
    }

    private func createMagnificat() -> Prayer {
        Prayer(
            title: "Magnificat (Song of Mary)",
            tags: traditionalTagVariants(for: "Magnificat"),
            body: """
            My soul proclaims the greatness of the Lord,
            my spirit rejoices in God my Savior;
            for he has looked with favor on his lowly servant.

            From this day all generations will call me blessed:
            the Almighty has done great things for me,
            and holy is his Name.

            He has mercy on those who fear him
            in every generation.
            He has shown the strength of his arm,
            he has scattered the proud in their conceit.

            He has cast down the mighty from their thrones,
            and has lifted up the lowly.
            He has filled the hungry with good things,
            and the rich he has sent away empty.

            He has come to the help of his servant Israel,
            for he has remembered his promise of mercy,
            the promise he made to our fathers,
            to Abraham and his children for ever.

            Glory to the Father, and to the Son, and to the Holy Spirit:
            as it was in the beginning, is now, and will be for ever. Amen.
            """,
            shortSummary: "Mary's beautiful song of praise and thanksgiving upon learning she would be the mother of Jesus.",
            scriptureRefs: ["Luke 1:46-55"]
        )
    }
}
