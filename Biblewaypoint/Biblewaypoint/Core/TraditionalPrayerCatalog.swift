//
//  TraditionalPrayerCatalog.swift
//  Biblewaypoint — Canonical traditional prayer text (aligned with TraditionalPrayerSeeder)
//
//  Single source for ambient traditional-prayer cards and MomentDeck `.prayer` cards.
//

import Foundation

/// Traditional prayers used across the app. Text matches `Docs/CherubSeedersArchive/TraditionalPrayerSeeder.swift`.
enum TraditionalPrayerCatalog {

    enum PrayerID: String, CaseIterable {
        case lordsPrayer
        case serenityPrayer
        case jesusPrayer
        case apostlesCreed
        case gloryBe
    }

    // MARK: - Ambient strip (SessionCurator resolves by title)

    static let ambientTraditionalPrayers: [TraditionalPrayerCard] = [
        card(.lordsPrayer),
        card(.serenityPrayer),
        card(.jesusPrayer),
        card(.apostlesCreed)
    ]

    // MARK: - Moment deck — which traditional prayers rotate per intent

    static let momentDeckPrayersByIntent: [String: [PrayerID]] = [
        "anxiety": [.serenityPrayer, .jesusPrayer, .lordsPrayer],
        "stress": [.serenityPrayer, .lordsPrayer, .jesusPrayer],
        "grief": [.jesusPrayer, .serenityPrayer, .lordsPrayer],
        "peace": [.serenityPrayer, .gloryBe, .lordsPrayer],
        "doubt": [.jesusPrayer, .serenityPrayer, .apostlesCreed],
        "gratitude": [.gloryBe, .lordsPrayer, .jesusPrayer],
        "guidance": [.serenityPrayer, .lordsPrayer, .jesusPrayer],
        "purpose": [.apostlesCreed, .lordsPrayer, .jesusPrayer],
        "unknown": [.lordsPrayer, .jesusPrayer, .serenityPrayer]
    ]

    static func momentTuple(for id: PrayerID) -> (String, String) {
        let c = card(id)
        return (c.title, c.body)
    }

    static func card(_ id: PrayerID) -> TraditionalPrayerCard {
        switch id {
        case .lordsPrayer:
            return TraditionalPrayerCard(
                title: "The Lord's Prayer",
                summary: "The prayer Jesus taught his disciples, covering worship, provision, forgiveness, and guidance.",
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
                """
            )
        case .serenityPrayer:
            return TraditionalPrayerCard(
                title: "The Serenity Prayer",
                summary: "A prayer for acceptance, courage, and wisdom in facing life's challenges.",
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
                """
            )
        case .jesusPrayer:
            return TraditionalPrayerCard(
                title: "The Jesus Prayer",
                summary: "A simple, repetitive prayer used in Eastern Christianity to center the mind and heart on Jesus.",
                body: """
                Lord Jesus Christ, Son of God,
                have mercy on me, a sinner.

                (Repeat as often as desired)
                """
            )
        case .apostlesCreed:
            return TraditionalPrayerCard(
                title: "The Apostles' Creed",
                summary: "The fundamental statement of Christian faith, summarizing core beliefs about God, Jesus, and the Church.",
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
                """
            )
        case .gloryBe:
            return TraditionalPrayerCard(
                title: "Glory Be",
                summary: "A short doxology praising the Trinity and affirming God's eternal nature.",
                body: """
                Glory be to the Father,
                and to the Son,
                and to the Holy Spirit.
                As it was in the beginning,
                is now, and ever shall be,
                world without end.
                Amen.
                """
            )
        }
    }
}
