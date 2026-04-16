//
//  GospelStory.swift
//  Biblewaypoint — Novel Mode gospel story data layer
//

import Foundation

// MARK: - Models

struct GospelStory: Identifiable, Equatable {
    let id: String
    let title: String
    let reference: String
    let tagline: String
    /// Sensory scene-setting shown before dialogue begins.
    let stageDirection: String
    let turns: [DialogueTurn]
    /// Shown after the last turn — tappable prompts that feed into the FM pipeline.
    let reflectionPrompts: [String]
    /// Used by SessionCurator to match story to emotional state.
    let semanticTags: [String]
    /// Asset names cycled as background images during dialogue. Empty = gradient only.
    let imageNames: [String]

    init(
        id: String, title: String, reference: String, tagline: String,
        stageDirection: String, turns: [DialogueTurn],
        reflectionPrompts: [String], semanticTags: [String],
        imageNames: [String] = []
    ) {
        self.id = id; self.title = title; self.reference = reference
        self.tagline = tagline; self.stageDirection = stageDirection
        self.turns = turns; self.reflectionPrompts = reflectionPrompts
        self.semanticTags = semanticTags; self.imageNames = imageNames
    }
}

struct DialogueTurn: Identifiable, Equatable {
    let id: String
    let speaker: Speaker
    let text: String
}

enum Speaker: Equatable {
    case jesus
    case narrator
    case named(String)

    var label: String {
        switch self {
        case .jesus:            return "Jesus"
        case .narrator:         return "Narrator"
        case .named(let name):  return name
        }
    }
}

// MARK: - Catalogue

enum GospelCatalogue {

    static let all: [GospelStory] = [
        teacherAndTheStorm,
        womanAtTheWell,
        theProdigalSon,
        blindBartimaeus,
        gethsemane,
        theRoadToEmmaus,
        theRaisingOfLazarus,
        jesusWashesTheDisciplesFeet,
        theParalyticThroughTheRoof,
        peterWalksOnWater,
        theGoodSamaritan,
        zacchaeus,
        theFeedingOfTheFiveThousand,
        jesusAndTheChildren,
        theForgivenWoman,
        doubtingThomas
    ]

    static func story(id: String) -> GospelStory? {
        all.first { $0.id == id }
    }

    // MARK: - The Teacher and the Storm (Mark 4:35-41)

    static let teacherAndTheStorm = GospelStory(
        id: "mark_4_teacher_and_storm",
        title: "The Teacher and the Storm",
        reference: "Mark 4:35-41",
        tagline: """
        The disciples are terrified as wind and waves threaten to capsize their boat. \
        Jesus is asleep in the stern. They wake him, desperate.
        """,
        stageDirection: """
        Evening falls over the Sea of Galilee. The sky darkens. What began as a breeze \
        becomes a wind that howls down the wadis and whips the water into foam. \
        The boat pitches. These are fishermen — they know what a storm can do. \
        And in the stern, somehow, Jesus sleeps on a cushion.
        """,
        turns: [
            DialogueTurn(
                id: "m1",
                speaker: .narrator,
                text: "That day, when evening came, he said to his disciples, “Let us go over to the other side.”"
            ),
            DialogueTurn(
                id: "m2",
                speaker: .narrator,
                text: "Leaving the crowd behind, they took him along, just as he was, in the boat. There were also other boats with him."
            ),
            DialogueTurn(
                id: "m3",
                speaker: .narrator,
                text: "A furious squall came up, and the waves broke over the boat, so that it was nearly swamped."
            ),
            DialogueTurn(
                id: "m4",
                speaker: .named("The Disciples"),
                text: "Teacher, don’t you care if we drown?"
            ),
            DialogueTurn(
                id: "m5",
                speaker: .narrator,
                text: "He got up, rebuked the wind and said to the waves, “Quiet! Be still!” Then the wind died down and it was completely calm."
            ),
            DialogueTurn(
                id: "m6",
                speaker: .jesus,
                text: "Why are you so afraid? Do you still have no faith?"
            ),
            DialogueTurn(
                id: "m7",
                speaker: .narrator,
                text: "They were terrified and asked each other, “Who is this? Even the wind and the waves obey him!”"
            )
        ],
        reflectionPrompts: [
            "Where does fear feel louder than faith for me right now?",
            "What would it mean to trust Jesus in the middle of the storm?",
            "What calms in me when I bring my panic to him honestly?"
        ],
        semanticTags: ["fear", "faith", "storm", "peace", "trust", "overwhelm"],
        imageNames: ["Lake", "Clouds", "PrayEveningMoonBG", "MistyMountains"]
    )

    // MARK: - Woman at the Well  (John 4:1-30)

    static let womanAtTheWell = GospelStory(
        id: "john_4_woman_at_well",
        title: "The Woman at the Well",
        reference: "John 4:1-30",
        tagline: "Jesus meets someone the world had given up on",
        stageDirection: """
        Midday. The sun sits at its highest and the air is still. \
        Every sensible person has gone indoors. \
        A well stands alone at the edge of the town of Sychar. \
        A Samaritan woman comes to draw water — alone, as she always does now. \
        She is not expecting company. She is not expecting anything.
        """,
        turns: [
            DialogueTurn(
                id: "t1",
                speaker: .narrator,
                text: "Jesus, tired from the journey, sat down beside the well. The woman arrived and began to lower her jar into the water. He watched her for a moment."
            ),
            DialogueTurn(
                id: "t2",
                speaker: .jesus,
                text: "Will you give me a drink?"
            ),
            DialogueTurn(
                id: "t3",
                speaker: .named("The Woman"),
                text: "You are a Jew and I am a Samaritan woman. How can you ask me for a drink?"
            ),
            DialogueTurn(
                id: "t4",
                speaker: .narrator,
                text: "She said it with the practiced flatness of someone who has learned to expect rejection before it arrives. Jews don't associate with Samaritans. Everyone knows that."
            ),
            DialogueTurn(
                id: "t5",
                speaker: .jesus,
                text: "If you knew the gift of God and who it is that asks you for a drink, you would have asked him and he would have given you living water."
            ),
            DialogueTurn(
                id: "t6",
                speaker: .named("The Woman"),
                text: "Sir, you have nothing to draw with and the well is deep. Where can you get this living water? Are you greater than our father Jacob, who gave us the well?"
            ),
            DialogueTurn(
                id: "t7",
                speaker: .jesus,
                text: "Everyone who drinks this water will be thirsty again. But whoever drinks the water I give them will never thirst. The water I give will become in them a spring of water welling up to eternal life."
            ),
            DialogueTurn(
                id: "t8",
                speaker: .named("The Woman"),
                text: "Sir, give me this water so that I won't get thirsty and have to keep coming here to draw water."
            ),
            DialogueTurn(
                id: "t9",
                speaker: .narrator,
                text: "There was a pause. What came next was not what she expected."
            ),
            DialogueTurn(
                id: "t10",
                speaker: .jesus,
                text: "Go, call your husband and come back."
            ),
            DialogueTurn(
                id: "t11",
                speaker: .named("The Woman"),
                text: "I have no husband."
            ),
            DialogueTurn(
                id: "t12",
                speaker: .jesus,
                text: "You are right when you say you have no husband. The fact is, you have had five husbands, and the man you now have is not your husband. What you have said is quite true."
            ),
            DialogueTurn(
                id: "t13",
                speaker: .narrator,
                text: "She went still. He had not said it with contempt. He said it the way you say something to someone you already know — completely, without surprise, without disgust. She had never been known like this before."
            ),
            DialogueTurn(
                id: "t14",
                speaker: .named("The Woman"),
                text: "Sir, I can see that you are a prophet. Our ancestors worshiped on this mountain, but you Jews say that the place where we must worship is in Jerusalem."
            ),
            DialogueTurn(
                id: "t15",
                speaker: .jesus,
                text: "Believe me, a time is coming when you will worship the Father neither on this mountain nor in Jerusalem. God is spirit, and his worshipers must worship in the Spirit and in truth."
            ),
            DialogueTurn(
                id: "t16",
                speaker: .named("The Woman"),
                text: "I know that Messiah is coming. When he comes, he will explain everything to us."
            ),
            DialogueTurn(
                id: "t17",
                speaker: .jesus,
                text: "I, the one speaking to you — I am he."
            ),
            DialogueTurn(
                id: "t18",
                speaker: .narrator,
                text: "She left her water jar beside the well and ran back into the town. She, who had come at noon to avoid people, ran toward them. \"Come,\" she called out, \"come and see a man who told me everything I ever did. Could this be the Messiah?\""
            )
        ],
        reflectionPrompts: [
            "Where do I feel unseen or disqualified — the way she did?",
            "What would it mean to be fully known and not condemned?",
            "She left her water jar and ran. What would I run toward?"
        ],
        semanticTags: ["shame", "identity", "belonging", "grace", "loneliness", "known", "encounter"],
        imageNames: ["Misty", "Road", "Sunrise", "Rocks"]
    )

    // MARK: - The Prodigal Son (Luke 15:11-32)

    static let theProdigalSon = GospelStory(
        id: "luke_15_prodigal_son",
        title: "The Prodigal Son",
        reference: "Luke 15:11-32",
        tagline: "A son who lost everything discovers his father never stopped waiting",
        stageDirection: """
        A road stretches toward a house on a hill. The dust hasn't settled \
        from years of absence. A young man walks slowly — thinner than when he left, \
        dressed in what remains of clothes that were once fine. He rehearses a speech \
        under his breath. He does not yet know that someone has been watching the road \
        every single day.
        """,
        turns: [
            DialogueTurn(
                id: "ps1",
                speaker: .jesus,
                text: "There was a man who had two sons."
            ),
            DialogueTurn(
                id: "ps2",
                speaker: .named("The Younger Son"),
                text: "Father, give me my share of the estate."
            ),
            DialogueTurn(
                id: "ps3",
                speaker: .narrator,
                text: "So the father divided his property between them. Not long after, the younger son gathered all he had and set off for a distant country, where he squandered his wealth in wild living."
            ),
            DialogueTurn(
                id: "ps4",
                speaker: .narrator,
                text: "After he had spent everything, a severe famine struck that whole country, and he began to be in need. So he went and hired himself out to a citizen of that country, who sent him to his fields to feed pigs."
            ),
            DialogueTurn(
                id: "ps5",
                speaker: .narrator,
                text: "He longed to fill his stomach with the pods that the pigs were eating, but no one gave him anything."
            ),
            DialogueTurn(
                id: "ps6",
                speaker: .named("The Younger Son"),
                text: "How many of my father's hired servants have food to spare, and here I am starving to death! I will set out and go back to my father and say to him: Father, I have sinned against heaven and against you. I am no longer worthy to be called your son; make me like one of your hired servants."
            ),
            DialogueTurn(
                id: "ps7",
                speaker: .narrator,
                text: "So he got up and went to his father. But while he was still a long way off, his father saw him and was filled with compassion for him; he ran to his son, threw his arms around him and kissed him."
            ),
            DialogueTurn(
                id: "ps8",
                speaker: .named("The Younger Son"),
                text: "Father, I have sinned against heaven and against you. I am no longer worthy to be called your son."
            ),
            DialogueTurn(
                id: "ps9",
                speaker: .narrator,
                text: "But the father didn't let him finish."
            ),
            DialogueTurn(
                id: "ps10",
                speaker: .named("The Father"),
                text: "Quick! Bring the best robe and put it on him. Put a ring on his finger and sandals on his feet. Bring the fattened calf and kill it. Let's have a feast and celebrate."
            ),
            DialogueTurn(
                id: "ps11",
                speaker: .named("The Father"),
                text: "For this son of mine was dead and is alive again; he was lost and is found."
            ),
            DialogueTurn(
                id: "ps12",
                speaker: .narrator,
                text: "So they began to celebrate. Meanwhile, the older son was in the field. When he came near the house, he heard music and dancing."
            ),
            DialogueTurn(
                id: "ps13",
                speaker: .named("The Older Son"),
                text: "Look! All these years I've been slaving for you and never disobeyed your orders. Yet you never gave me even a young goat so I could celebrate with my friends. But when this son of yours who has squandered your property comes home, you kill the fattened calf for him!"
            ),
            DialogueTurn(
                id: "ps14",
                speaker: .named("The Father"),
                text: "My son, you are always with me, and everything I have is yours. But we had to celebrate and be glad, because this brother of yours was dead and is alive again; he was lost and is found."
            ),
            DialogueTurn(
                id: "ps15",
                speaker: .narrator,
                text: "The story ends there. Jesus never tells us whether the older brother went inside."
            )
        ],
        reflectionPrompts: [
            "Am I more like the younger son or the older one right now?",
            "What would it feel like to be welcomed home without conditions?",
            "Is there someone I'm struggling to celebrate being restored?"
        ],
        semanticTags: ["forgiveness", "homecoming", "grace", "shame", "resentment", "father", "restoration", "worthiness"],
        imageNames: ["ProdigalSon", "Road", "Ranch", "Sunrise_over_valley"]
    )

    // MARK: - Blind Bartimaeus (Mark 10:46-52)

    static let blindBartimaeus = GospelStory(
        id: "mark_10_blind_bartimaeus",
        title: "Blind Bartimaeus",
        reference: "Mark 10:46-52",
        tagline: "A blind beggar refuses to be silenced — and Jesus stops for him",
        stageDirection: """
        The road out of Jericho is packed. Jesus is passing through with his \
        disciples and a large crowd. At the roadside sits a blind man — Bartimaeus, \
        son of Timaeus — begging. He can hear the commotion. He can hear the name \
        on everyone's lips. And something in him decides: this is the moment.
        """,
        turns: [
            DialogueTurn(
                id: "bb1",
                speaker: .narrator,
                text: "As Jesus and his disciples, together with a large crowd, were leaving Jericho, a blind man, Bartimaeus, was sitting by the roadside begging."
            ),
            DialogueTurn(
                id: "bb2",
                speaker: .narrator,
                text: "When he heard that it was Jesus of Nazareth, he began to shout."
            ),
            DialogueTurn(
                id: "bb3",
                speaker: .named("Bartimaeus"),
                text: "Jesus, Son of David, have mercy on me!"
            ),
            DialogueTurn(
                id: "bb4",
                speaker: .narrator,
                text: "Many rebuked him and told him to be quiet. But he shouted all the more."
            ),
            DialogueTurn(
                id: "bb5",
                speaker: .named("Bartimaeus"),
                text: "Son of David, have mercy on me!"
            ),
            DialogueTurn(
                id: "bb6",
                speaker: .narrator,
                text: "Jesus stopped."
            ),
            DialogueTurn(
                id: "bb7",
                speaker: .jesus,
                text: "Call him."
            ),
            DialogueTurn(
                id: "bb8",
                speaker: .narrator,
                text: "So they called to the blind man. \"Cheer up! On your feet! He's calling you.\" Throwing his cloak aside, he jumped to his feet and came to Jesus."
            ),
            DialogueTurn(
                id: "bb9",
                speaker: .jesus,
                text: "What do you want me to do for you?"
            ),
            DialogueTurn(
                id: "bb10",
                speaker: .named("Bartimaeus"),
                text: "Rabbi, I want to see."
            ),
            DialogueTurn(
                id: "bb11",
                speaker: .jesus,
                text: "Go. Your faith has healed you."
            ),
            DialogueTurn(
                id: "bb12",
                speaker: .narrator,
                text: "Immediately he received his sight and followed Jesus along the road."
            )
        ],
        reflectionPrompts: [
            "What would I cry out for if I knew Jesus would stop and listen?",
            "Who or what has been telling me to stay quiet about what I need?",
            "What does it mean that Jesus asked him what he wanted — didn't he already know?"
        ],
        semanticTags: ["healing", "persistence", "faith", "desperation", "courage", "seen", "asking"],
        imageNames: ["Road", "Misty", "Sunrise", "Shepard"]
    )

    // MARK: - Gethsemane (Matthew 26:36-46)

    static let gethsemane = GospelStory(
        id: "matt_26_gethsemane",
        title: "The Garden of Gethsemane",
        reference: "Matthew 26:36-46",
        tagline: "The night Jesus asked his closest friends to stay awake with him — and they couldn't",
        stageDirection: """
        Night. An olive grove called Gethsemane, just outside Jerusalem. \
        The Passover meal is over. Judas has already left the table. \
        Jesus knows what is coming. He brings Peter, James, and John \
        deeper into the garden with him. His soul is overwhelmed with sorrow.
        """,
        turns: [
            DialogueTurn(
                id: "g1",
                speaker: .narrator,
                text: "Then Jesus went with his disciples to a place called Gethsemane, and he said to them, \"Sit here while I go over there and pray.\""
            ),
            DialogueTurn(
                id: "g2",
                speaker: .narrator,
                text: "He took Peter and the two sons of Zebedee along with him, and he began to be sorrowful and troubled."
            ),
            DialogueTurn(
                id: "g3",
                speaker: .jesus,
                text: "My soul is overwhelmed with sorrow to the point of death. Stay here and keep watch with me."
            ),
            DialogueTurn(
                id: "g4",
                speaker: .narrator,
                text: "Going a little farther, he fell with his face to the ground and prayed."
            ),
            DialogueTurn(
                id: "g5",
                speaker: .jesus,
                text: "My Father, if it is possible, may this cup be taken from me. Yet not as I will, but as you will."
            ),
            DialogueTurn(
                id: "g6",
                speaker: .narrator,
                text: "Then he returned to his disciples and found them sleeping."
            ),
            DialogueTurn(
                id: "g7",
                speaker: .jesus,
                text: "Couldn't you men keep watch with me for one hour? Watch and pray so that you will not fall into temptation. The spirit is willing, but the flesh is weak."
            ),
            DialogueTurn(
                id: "g8",
                speaker: .narrator,
                text: "He went away a second time and prayed."
            ),
            DialogueTurn(
                id: "g9",
                speaker: .jesus,
                text: "My Father, if it is not possible for this cup to be taken away unless I drink it, may your will be done."
            ),
            DialogueTurn(
                id: "g10",
                speaker: .narrator,
                text: "When he came back, he again found them sleeping, because their eyes were heavy. So he left them and went away once more and prayed the third time, saying the same thing."
            ),
            DialogueTurn(
                id: "g11",
                speaker: .narrator,
                text: "Then he returned to the disciples."
            ),
            DialogueTurn(
                id: "g12",
                speaker: .jesus,
                text: "Are you still sleeping and resting? Look, the hour has come, and the Son of Man is delivered into the hands of sinners. Rise! Let us go! Here comes my betrayer!"
            )
        ],
        reflectionPrompts: [
            "Have I ever felt alone in something I had to face — even surrounded by people?",
            "What does it mean that Jesus asked God to take the cup away before choosing to drink it?",
            "Where in my life am I saying 'not my will, but yours'?"
        ],
        semanticTags: ["suffering", "loneliness", "surrender", "prayer", "grief", "obedience", "abandonment", "courage"],
        imageNames: ["PrayEveningMoonBG", "Forest", "Rocks", "MistyMountains"]
    )

    // MARK: - The Road to Emmaus (Luke 24:13-35)

    static let theRoadToEmmaus = GospelStory(
        id: "luke_24_road_to_emmaus",
        title: "The Road to Emmaus",
        reference: "Luke 24:13-35",
        tagline: "Two grieving disciples walk beside Jesus for hours — without recognizing him",
        stageDirection: """
        Sunday afternoon. The crucifixion was two days ago. Two of Jesus' followers \
        are walking the seven miles from Jerusalem to a village called Emmaus. \
        They are talking about everything that has happened — the arrest, the trial, \
        the cross. Their faces are downcast. A stranger falls into step beside them.
        """,
        turns: [
            DialogueTurn(
                id: "re1",
                speaker: .narrator,
                text: "Now that same day two of them were going to a village called Emmaus, about seven miles from Jerusalem. They were talking with each other about everything that had happened."
            ),
            DialogueTurn(
                id: "re2",
                speaker: .narrator,
                text: "As they talked and discussed these things with each other, Jesus himself came up and walked along with them; but they were kept from recognizing him."
            ),
            DialogueTurn(
                id: "re3",
                speaker: .jesus,
                text: "What are you discussing together as you walk along?"
            ),
            DialogueTurn(
                id: "re4",
                speaker: .narrator,
                text: "They stood still, their faces downcast."
            ),
            DialogueTurn(
                id: "re5",
                speaker: .named("Cleopas"),
                text: "Are you the only one visiting Jerusalem who does not know the things that have happened there in these days?"
            ),
            DialogueTurn(
                id: "re6",
                speaker: .jesus,
                text: "What things?"
            ),
            DialogueTurn(
                id: "re7",
                speaker: .named("Cleopas"),
                text: "About Jesus of Nazareth. He was a prophet, powerful in word and deed before God and all the people. The chief priests and our rulers handed him over to be sentenced to death, and they crucified him."
            ),
            DialogueTurn(
                id: "re8",
                speaker: .named("Cleopas"),
                text: "But we had hoped that he was the one who was going to redeem Israel. And what is more, it is the third day since all this took place."
            ),
            DialogueTurn(
                id: "re9",
                speaker: .named("Cleopas"),
                text: "In addition, some of our women amazed us. They went to the tomb early this morning but didn't find his body. They came and told us that they had seen a vision of angels, who said he was alive."
            ),
            DialogueTurn(
                id: "re10",
                speaker: .jesus,
                text: "How foolish you are, and how slow to believe all that the prophets have spoken! Did not the Messiah have to suffer these things and then enter his glory?"
            ),
            DialogueTurn(
                id: "re11",
                speaker: .narrator,
                text: "And beginning with Moses and all the Prophets, he explained to them what was said in all the Scriptures concerning himself."
            ),
            DialogueTurn(
                id: "re12",
                speaker: .narrator,
                text: "As they approached the village, Jesus continued on as if he were going farther."
            ),
            DialogueTurn(
                id: "re13",
                speaker: .named("Cleopas"),
                text: "Stay with us, for it is nearly evening; the day is almost over."
            ),
            DialogueTurn(
                id: "re14",
                speaker: .narrator,
                text: "So he went in to stay with them. When he was at the table with them, he took bread, gave thanks, broke it and began to give it to them."
            ),
            DialogueTurn(
                id: "re15",
                speaker: .narrator,
                text: "Then their eyes were opened and they recognized him — and he disappeared from their sight."
            ),
            DialogueTurn(
                id: "re16",
                speaker: .named("Cleopas"),
                text: "Were not our hearts burning within us while he talked with us on the road and opened the Scriptures to us?"
            ),
            DialogueTurn(
                id: "re17",
                speaker: .narrator,
                text: "They got up and returned at once to Jerusalem. There they found the Eleven and those with them, assembled together."
            ),
            DialogueTurn(
                id: "re18",
                speaker: .named("The Disciples"),
                text: "It is true! The Lord has risen!"
            )
        ],
        reflectionPrompts: [
            "Have I ever been walking through grief and missed that God was beside me?",
            "What might Jesus be trying to show me in a season that feels hopeless?",
            "Where has my heart burned — a moment I sensed God was near, even if I couldn't explain it?"
        ],
        semanticTags: ["grief", "hope", "resurrection", "recognition", "presence", "journey", "loss", "revelation"],
        imageNames: ["Road", "MistyMountains", "Sunrise", "PeacefulMountainsBackground"]
    )

    // MARK: - The Raising of Lazarus (John 11:1-44)

    static let theRaisingOfLazarus = GospelStory(
        id: "john_11_raising_of_lazarus",
        title: "The Raising of Lazarus",
        reference: "John 11:1-44",
        tagline: "Jesus arrives too late — on purpose. And then he weeps.",
        stageDirection: """
        The village of Bethany, less than two miles from Jerusalem. \
        Lazarus has been dead four days. The tomb is sealed with a stone. \
        Martha and Mary have been mourning, surrounded by neighbors. \
        Word reaches them: Jesus is finally coming. Martha gets up \
        and goes out to meet him on the road. Mary stays in the house.
        """,
        turns: [
            DialogueTurn(
                id: "lz1",
                speaker: .narrator,
                text: "Now a man named Lazarus was sick. He was from Bethany, the village of Mary and her sister Martha. So the sisters sent word to Jesus: \"Lord, the one you love is sick.\""
            ),
            DialogueTurn(
                id: "lz2",
                speaker: .narrator,
                text: "When he heard this, Jesus said, \"This sickness will not end in death. It is for God's glory.\" Yet he stayed where he was two more days."
            ),
            DialogueTurn(
                id: "lz3",
                speaker: .narrator,
                text: "By the time Jesus arrived, Lazarus had already been in the tomb for four days. Martha went out to meet him, but Mary stayed at home."
            ),
            DialogueTurn(
                id: "lz4",
                speaker: .named("Martha"),
                text: "Lord, if you had been here, my brother would not have died. But I know that even now God will give you whatever you ask."
            ),
            DialogueTurn(
                id: "lz5",
                speaker: .jesus,
                text: "Your brother will rise again."
            ),
            DialogueTurn(
                id: "lz6",
                speaker: .named("Martha"),
                text: "I know he will rise again in the resurrection at the last day."
            ),
            DialogueTurn(
                id: "lz7",
                speaker: .jesus,
                text: "I am the resurrection and the life. The one who believes in me will live, even though they die; and whoever lives by believing in me will never die. Do you believe this?"
            ),
            DialogueTurn(
                id: "lz8",
                speaker: .named("Martha"),
                text: "Yes, Lord. I believe that you are the Messiah, the Son of God, who is to come into the world."
            ),
            DialogueTurn(
                id: "lz9",
                speaker: .narrator,
                text: "Martha went back and called her sister Mary. \"The Teacher is here,\" she said, \"and is asking for you.\" Mary got up quickly and went to him. When she reached him, she fell at his feet."
            ),
            DialogueTurn(
                id: "lz10",
                speaker: .named("Mary"),
                text: "Lord, if you had been here, my brother would not have died."
            ),
            DialogueTurn(
                id: "lz11",
                speaker: .narrator,
                text: "When Jesus saw her weeping, and the Jews who had come along with her also weeping, he was deeply moved in spirit and troubled."
            ),
            DialogueTurn(
                id: "lz12",
                speaker: .jesus,
                text: "Where have you laid him?"
            ),
            DialogueTurn(
                id: "lz13",
                speaker: .narrator,
                text: "\"Come and see, Lord,\" they replied. Jesus wept."
            ),
            DialogueTurn(
                id: "lz14",
                speaker: .narrator,
                text: "Then the Jews said, \"See how he loved him!\" But some of them said, \"Could not he who opened the eyes of the blind man have kept this man from dying?\""
            ),
            DialogueTurn(
                id: "lz15",
                speaker: .narrator,
                text: "Jesus, once more deeply moved, came to the tomb. It was a cave with a stone laid across the entrance."
            ),
            DialogueTurn(
                id: "lz16",
                speaker: .jesus,
                text: "Take away the stone."
            ),
            DialogueTurn(
                id: "lz17",
                speaker: .named("Martha"),
                text: "But, Lord, by this time there is a bad odor, for he has been there four days."
            ),
            DialogueTurn(
                id: "lz18",
                speaker: .jesus,
                text: "Did I not tell you that if you believe, you will see the glory of God?"
            ),
            DialogueTurn(
                id: "lz19",
                speaker: .narrator,
                text: "So they took away the stone. Then Jesus looked up."
            ),
            DialogueTurn(
                id: "lz20",
                speaker: .jesus,
                text: "Father, I thank you that you have heard me. I knew that you always hear me, but I said this for the benefit of the people standing here, that they may believe that you sent me."
            ),
            DialogueTurn(
                id: "lz21",
                speaker: .jesus,
                text: "Lazarus, come out!"
            ),
            DialogueTurn(
                id: "lz22",
                speaker: .narrator,
                text: "The dead man came out, his hands and feet wrapped with strips of linen, and a cloth around his face."
            ),
            DialogueTurn(
                id: "lz23",
                speaker: .jesus,
                text: "Take off the grave clothes and let him go."
            )
        ],
        reflectionPrompts: [
            "Where does it feel like God showed up too late in my life?",
            "What does it mean that Jesus wept — even knowing what he was about to do?",
            "Is there something in me that feels dead that I'm afraid to bring to him?"
        ],
        semanticTags: ["grief", "death", "loss", "faith", "delay", "resurrection", "tears", "power", "trust"],
        imageNames: ["Misty", "Rocks", "MountainLake", "Sunrise"]
    )

    // MARK: - Jesus Washes the Disciples' Feet (John 13:1-17)

    static let jesusWashesTheDisciplesFeet = GospelStory(
        id: "john_13_washing_feet",
        title: "Jesus Washes Their Feet",
        reference: "John 13:1-17",
        tagline: "The night before his death, the Teacher becomes the servant",
        stageDirection: """
        An upper room in Jerusalem. The evening meal is being served. \
        It is the night before Passover — the night before everything changes. \
        Jesus knows that the hour has come for him to leave this world. \
        He knows who will betray him. He knows what awaits. \
        He gets up from the meal, takes off his outer garment, \
        and wraps a towel around his waist.
        """,
        turns: [
            DialogueTurn(
                id: "wf1",
                speaker: .narrator,
                text: "It was just before the Passover Festival. Jesus knew that the hour had come for him to leave this world and go to the Father. Having loved his own who were in the world, he loved them to the end."
            ),
            DialogueTurn(
                id: "wf2",
                speaker: .narrator,
                text: "The evening meal was in progress. Jesus got up from the meal, took off his outer clothing, and wrapped a towel around his waist. After that, he poured water into a basin and began to wash his disciples' feet, drying them with the towel."
            ),
            DialogueTurn(
                id: "wf3",
                speaker: .narrator,
                text: "He came to Simon Peter."
            ),
            DialogueTurn(
                id: "wf4",
                speaker: .named("Peter"),
                text: "Lord, are you going to wash my feet?"
            ),
            DialogueTurn(
                id: "wf5",
                speaker: .jesus,
                text: "You do not realize now what I am doing, but later you will understand."
            ),
            DialogueTurn(
                id: "wf6",
                speaker: .named("Peter"),
                text: "No! You shall never wash my feet."
            ),
            DialogueTurn(
                id: "wf7",
                speaker: .jesus,
                text: "Unless I wash you, you have no part with me."
            ),
            DialogueTurn(
                id: "wf8",
                speaker: .named("Peter"),
                text: "Then, Lord, not just my feet but my hands and my head as well!"
            ),
            DialogueTurn(
                id: "wf9",
                speaker: .jesus,
                text: "Those who have had a bath need only to wash their feet; their whole body is clean. And you are clean, though not every one of you."
            ),
            DialogueTurn(
                id: "wf10",
                speaker: .narrator,
                text: "He knew who was going to betray him, and that was why he said not every one was clean."
            ),
            DialogueTurn(
                id: "wf11",
                speaker: .narrator,
                text: "When he had finished washing their feet, he put on his clothes and returned to his place."
            ),
            DialogueTurn(
                id: "wf12",
                speaker: .jesus,
                text: "Do you understand what I have done for you? You call me 'Teacher' and 'Lord,' and rightly so, for that is what I am."
            ),
            DialogueTurn(
                id: "wf13",
                speaker: .jesus,
                text: "Now that I, your Lord and Teacher, have washed your feet, you also should wash one another's feet. I have set you an example that you should do as I have done for you."
            ),
            DialogueTurn(
                id: "wf14",
                speaker: .jesus,
                text: "Very truly I tell you, no servant is greater than his master, nor is a messenger greater than the one who sent him. Now that you know these things, you will be blessed if you do them."
            )
        ],
        reflectionPrompts: [
            "Is there someone I'm too proud to serve — or too proud to let serve me?",
            "What would it look like to lead the way Jesus did here?",
            "Why is it sometimes harder to receive love than to give it?"
        ],
        semanticTags: ["humility", "service", "love", "leadership", "vulnerability", "pride", "sacrifice"],
        imageNames: ["BarnEvening", "PrayEveningMoonBG", "MistyMountains"]
    )

    // MARK: - The Paralytic Through the Roof (Mark 2:1-12)

    static let theParalyticThroughTheRoof = GospelStory(
        id: "mark_2_paralytic_roof",
        title: "Through the Roof",
        reference: "Mark 2:1-12",
        tagline: "Four friends refuse to let a crowd stop them from reaching Jesus",
        stageDirection: """
        Capernaum. Word has spread that Jesus is in a house, and so many people \
        have gathered that there is no room left — not even outside the door. \
        He is speaking the word to them. Four men arrive carrying their paralyzed \
        friend on a mat. They cannot get through. They look at the crowd. \
        They look at the roof.
        """,
        turns: [
            DialogueTurn(
                id: "pr1",
                speaker: .narrator,
                text: "A few days later, when Jesus again entered Capernaum, the people heard that he had come home. They gathered in such large numbers that there was no room left, not even outside the door, and he preached the word to them."
            ),
            DialogueTurn(
                id: "pr2",
                speaker: .narrator,
                text: "Some men came, bringing to him a paralyzed man, carried by four of them. Since they could not get him to Jesus because of the crowd, they made an opening in the roof above Jesus by digging through it."
            ),
            DialogueTurn(
                id: "pr3",
                speaker: .narrator,
                text: "Then they lowered the mat the man was lying on. When Jesus saw their faith, he said to the paralyzed man:"
            ),
            DialogueTurn(
                id: "pr4",
                speaker: .jesus,
                text: "Son, your sins are forgiven."
            ),
            DialogueTurn(
                id: "pr5",
                speaker: .narrator,
                text: "Now some teachers of the law were sitting there, thinking to themselves, \"Why does this fellow talk like that? He's blaspheming! Who can forgive sins but God alone?\""
            ),
            DialogueTurn(
                id: "pr6",
                speaker: .narrator,
                text: "Immediately Jesus knew in his spirit that this was what they were thinking in their hearts."
            ),
            DialogueTurn(
                id: "pr7",
                speaker: .jesus,
                text: "Why are you thinking these things? Which is easier: to say to this paralyzed man, 'Your sins are forgiven,' or to say, 'Get up, take your mat and walk'?"
            ),
            DialogueTurn(
                id: "pr8",
                speaker: .jesus,
                text: "But I want you to know that the Son of Man has authority on earth to forgive sins."
            ),
            DialogueTurn(
                id: "pr9",
                speaker: .jesus,
                text: "I tell you, get up, take your mat and go home."
            ),
            DialogueTurn(
                id: "pr10",
                speaker: .narrator,
                text: "He got up, took his mat and walked out in full view of them all. This amazed everyone and they praised God, saying, \"We have never seen anything like this!\""
            )
        ],
        reflectionPrompts: [
            "Who are the friends willing to carry me to Jesus — and am I letting them?",
            "What barrier feels like a roof between me and healing right now?",
            "Jesus forgave his sins before healing his body. What might that mean for me?"
        ],
        semanticTags: ["friendship", "healing", "faith", "forgiveness", "persistence", "community", "barriers"],
        imageNames: ["Waterfall", "Sunrise", "MountainLake"]
    )

    // MARK: - Peter Walks on Water (Matthew 14:22-33)

    static let peterWalksOnWater = GospelStory(
        id: "matt_14_peter_walks_on_water",
        title: "Peter Walks on Water",
        reference: "Matthew 14:22-33",
        tagline: "One disciple steps out of the boat — and learns what happens when faith wavers",
        stageDirection: """
        Sometime between three and six in the morning. The Sea of Galilee. \
        The disciples are in a boat, far from land, buffeted by waves because \
        the wind is against them. Jesus had sent them ahead while he went up \
        on a mountainside to pray. Now he comes toward them, walking on the lake. \
        They see a figure on the water and are terrified.
        """,
        turns: [
            DialogueTurn(
                id: "pw1",
                speaker: .narrator,
                text: "Immediately Jesus made the disciples get into the boat and go on ahead of him to the other side, while he dismissed the crowd. After he had dismissed them, he went up on a mountainside by himself to pray."
            ),
            DialogueTurn(
                id: "pw2",
                speaker: .narrator,
                text: "Later that night, he was there alone, and the boat was already a considerable distance from land, buffeted by the waves because the wind was against it."
            ),
            DialogueTurn(
                id: "pw3",
                speaker: .narrator,
                text: "Shortly before dawn Jesus went out to them, walking on the lake. When the disciples saw him walking on the lake, they were terrified."
            ),
            DialogueTurn(
                id: "pw4",
                speaker: .named("The Disciples"),
                text: "It's a ghost!"
            ),
            DialogueTurn(
                id: "pw5",
                speaker: .jesus,
                text: "Take courage! It is I. Don't be afraid."
            ),
            DialogueTurn(
                id: "pw6",
                speaker: .named("Peter"),
                text: "Lord, if it's you, tell me to come to you on the water."
            ),
            DialogueTurn(
                id: "pw7",
                speaker: .jesus,
                text: "Come."
            ),
            DialogueTurn(
                id: "pw8",
                speaker: .narrator,
                text: "Then Peter got down out of the boat, walked on the water and came toward Jesus."
            ),
            DialogueTurn(
                id: "pw9",
                speaker: .narrator,
                text: "But when he saw the wind, he was afraid and, beginning to sink, cried out:"
            ),
            DialogueTurn(
                id: "pw10",
                speaker: .named("Peter"),
                text: "Lord, save me!"
            ),
            DialogueTurn(
                id: "pw11",
                speaker: .narrator,
                text: "Immediately Jesus reached out his hand and caught him."
            ),
            DialogueTurn(
                id: "pw12",
                speaker: .jesus,
                text: "You of little faith, why did you doubt?"
            ),
            DialogueTurn(
                id: "pw13",
                speaker: .narrator,
                text: "And when they climbed into the boat, the wind died down. Then those who were in the boat worshiped him."
            ),
            DialogueTurn(
                id: "pw14",
                speaker: .named("The Disciples"),
                text: "Truly you are the Son of God."
            )
        ],
        reflectionPrompts: [
            "Where have I stepped out in faith and then started to sink?",
            "What am I looking at that's pulling my eyes off Jesus right now?",
            "Peter sank — but he was the only one who got out of the boat. What does that say?"
        ],
        semanticTags: ["faith", "doubt", "fear", "courage", "risk", "trust", "sinking", "rescue"],
        imageNames: ["Lake", "PrayEveningMoonBG", "Clouds", "Waterfall"]
    )

    // MARK: - The Good Samaritan (Luke 10:25-37)

    static let theGoodSamaritan = GospelStory(
        id: "luke_10_good_samaritan",
        title: "The Good Samaritan",
        reference: "Luke 10:25-37",
        tagline: "A parable that redefines who your neighbor really is",
        stageDirection: """
        A crowd. A legal expert stands up to test Jesus. He already knows the law. \
        He wants to justify himself. Jesus, as he often does, answers the question \
        with a story — one that will make the expert answer his own question.
        """,
        turns: [
            DialogueTurn(
                id: "gs1",
                speaker: .narrator,
                text: "On one occasion an expert in the law stood up to test Jesus."
            ),
            DialogueTurn(
                id: "gs2",
                speaker: .named("The Expert"),
                text: "Teacher, what must I do to inherit eternal life?"
            ),
            DialogueTurn(
                id: "gs3",
                speaker: .jesus,
                text: "What is written in the Law? How do you read it?"
            ),
            DialogueTurn(
                id: "gs4",
                speaker: .named("The Expert"),
                text: "Love the Lord your God with all your heart and with all your soul and with all your strength and with all your mind; and love your neighbor as yourself."
            ),
            DialogueTurn(
                id: "gs5",
                speaker: .jesus,
                text: "You have answered correctly. Do this and you will live."
            ),
            DialogueTurn(
                id: "gs6",
                speaker: .narrator,
                text: "But he wanted to justify himself, so he asked Jesus:"
            ),
            DialogueTurn(
                id: "gs7",
                speaker: .named("The Expert"),
                text: "And who is my neighbor?"
            ),
            DialogueTurn(
                id: "gs8",
                speaker: .jesus,
                text: "A man was going down from Jerusalem to Jericho, when he was attacked by robbers. They stripped him of his clothes, beat him and went away, leaving him half dead."
            ),
            DialogueTurn(
                id: "gs9",
                speaker: .jesus,
                text: "A priest happened to be going down the same road, and when he saw the man, he passed by on the other side. So too, a Levite, when he came to the place and saw him, passed by on the other side."
            ),
            DialogueTurn(
                id: "gs10",
                speaker: .jesus,
                text: "But a Samaritan, as he traveled, came where the man was; and when he saw him, he took pity on him. He went to him and bandaged his wounds, pouring on oil and wine. Then he put the man on his own donkey, brought him to an inn and took care of him."
            ),
            DialogueTurn(
                id: "gs11",
                speaker: .jesus,
                text: "The next day he took out two denarii and gave them to the innkeeper. 'Look after him,' he said, 'and when I return, I will reimburse you for any extra expense you may have.'"
            ),
            DialogueTurn(
                id: "gs12",
                speaker: .jesus,
                text: "Which of these three do you think was a neighbor to the man who fell into the hands of robbers?"
            ),
            DialogueTurn(
                id: "gs13",
                speaker: .named("The Expert"),
                text: "The one who had mercy on him."
            ),
            DialogueTurn(
                id: "gs14",
                speaker: .jesus,
                text: "Go and do likewise."
            )
        ],
        reflectionPrompts: [
            "Who is the person I've been walking past that needs me to stop?",
            "Have I ever been the one on the side of the road — and who stopped for me?",
            "What makes it hard to show mercy to someone I wouldn't normally help?"
        ],
        semanticTags: ["compassion", "mercy", "neighbor", "justice", "prejudice", "action", "love", "indifference"],
        imageNames: ["Road", "Travel", "Sunrise_over_valley"]
    )

    // MARK: - Zacchaeus (Luke 19:1-10)

    static let zacchaeus = GospelStory(
        id: "luke_19_zacchaeus",
        title: "Zacchaeus",
        reference: "Luke 19:1-10",
        tagline: "A corrupt tax collector climbs a tree — and Jesus invites himself to dinner",
        stageDirection: """
        Jericho. Jesus is passing through. The streets are crowded with people \
        pressing in to see him. In this city lives Zacchaeus — a chief tax collector, \
        wealthy, and deeply disliked. He is short and cannot see over the crowd. \
        So he does something undignified: he runs ahead and climbs a sycamore-fig tree.
        """,
        turns: [
            DialogueTurn(
                id: "z1",
                speaker: .narrator,
                text: "Jesus entered Jericho and was passing through. A man was there by the name of Zacchaeus; he was a chief tax collector and was wealthy."
            ),
            DialogueTurn(
                id: "z2",
                speaker: .narrator,
                text: "He wanted to see who Jesus was, but because he was short he could not see over the crowd. So he ran ahead and climbed a sycamore-fig tree to see him, since Jesus was coming that way."
            ),
            DialogueTurn(
                id: "z3",
                speaker: .narrator,
                text: "When Jesus reached the spot, he looked up."
            ),
            DialogueTurn(
                id: "z4",
                speaker: .jesus,
                text: "Zacchaeus, come down immediately. I must stay at your house today."
            ),
            DialogueTurn(
                id: "z5",
                speaker: .narrator,
                text: "So he came down at once and welcomed him gladly."
            ),
            DialogueTurn(
                id: "z6",
                speaker: .narrator,
                text: "All the people saw this and began to mutter, \"He has gone to be the guest of a sinner.\""
            ),
            DialogueTurn(
                id: "z7",
                speaker: .named("Zacchaeus"),
                text: "Look, Lord! Here and now I give half of my possessions to the poor, and if I have cheated anybody out of anything, I will pay back four times the amount."
            ),
            DialogueTurn(
                id: "z8",
                speaker: .jesus,
                text: "Today salvation has come to this house, because this man, too, is a son of Abraham."
            ),
            DialogueTurn(
                id: "z9",
                speaker: .jesus,
                text: "For the Son of Man came to seek and to save the lost."
            )
        ],
        reflectionPrompts: [
            "What lengths would I go to just to catch a glimpse of Jesus?",
            "Is there an area of my life where encountering Jesus is changing how I treat others?",
            "What does it mean that Jesus chose to go to the house of the person everyone else rejected?"
        ],
        semanticTags: ["acceptance", "shame", "transformation", "seeking", "repentance", "grace", "outcast", "generosity"],
        imageNames: ["Sunrise", "Road", "BarnEvening", "Ranch"]
    )

    // MARK: - The Feeding of the Five Thousand (John 6:1-14)

    static let theFeedingOfTheFiveThousand = GospelStory(
        id: "john_6_feeding_five_thousand",
        title: "The Feeding of the Five Thousand",
        reference: "John 6:1-14",
        tagline: "A boy's small lunch and an impossible crowd — Jesus multiplies what is offered",
        stageDirection: """
        A hillside near the Sea of Galilee. A great crowd has followed Jesus \
        because they have seen the signs he performed. He looks up and sees them \
        coming toward him — thousands of people. There is no market nearby. \
        The disciples see a problem. Jesus sees an opportunity.
        """,
        turns: [
            DialogueTurn(
                id: "ff1",
                speaker: .narrator,
                text: "Some time after this, Jesus crossed to the far shore of the Sea of Galilee, and a great crowd of people followed him because they saw the signs he had performed by healing the sick."
            ),
            DialogueTurn(
                id: "ff2",
                speaker: .narrator,
                text: "Then Jesus went up on a mountainside and sat down with his disciples. When he looked up and saw a great crowd coming toward him, he said to Philip:"
            ),
            DialogueTurn(
                id: "ff3",
                speaker: .jesus,
                text: "Where shall we buy bread for these people to eat?"
            ),
            DialogueTurn(
                id: "ff4",
                speaker: .narrator,
                text: "He asked this only to test him, for he already had in mind what he was going to do."
            ),
            DialogueTurn(
                id: "ff5",
                speaker: .named("Philip"),
                text: "It would take more than half a year's wages to buy enough bread for each one to have a bite!"
            ),
            DialogueTurn(
                id: "ff6",
                speaker: .named("Andrew"),
                text: "Here is a boy with five small barley loaves and two small fish, but how far will they go among so many?"
            ),
            DialogueTurn(
                id: "ff7",
                speaker: .jesus,
                text: "Have the people sit down."
            ),
            DialogueTurn(
                id: "ff8",
                speaker: .narrator,
                text: "There was plenty of grass in that place, and they sat down — about five thousand men were there."
            ),
            DialogueTurn(
                id: "ff9",
                speaker: .narrator,
                text: "Jesus then took the loaves, gave thanks, and distributed to those who were seated as much as they wanted. He did the same with the fish."
            ),
            DialogueTurn(
                id: "ff10",
                speaker: .narrator,
                text: "When they had all had enough to eat, he said to his disciples:"
            ),
            DialogueTurn(
                id: "ff11",
                speaker: .jesus,
                text: "Gather the pieces that are left over. Let nothing be wasted."
            ),
            DialogueTurn(
                id: "ff12",
                speaker: .narrator,
                text: "So they gathered them and filled twelve baskets with the pieces of the five barley loaves left over by those who had eaten."
            ),
            DialogueTurn(
                id: "ff13",
                speaker: .narrator,
                text: "After the people saw the sign Jesus performed, they began to say, \"Surely this is the Prophet who is to come into the world.\""
            )
        ],
        reflectionPrompts: [
            "What small thing do I have that feels inadequate — but could be offered?",
            "Where am I focused on scarcity when God might be preparing abundance?",
            "What does it mean that there were twelve baskets left over?"
        ],
        semanticTags: ["provision", "abundance", "scarcity", "faith", "generosity", "offering", "trust", "miracle"],
        imageNames: ["Sunrise_over_valley", "MountainLake", "Clouds"]
    )

    // MARK: - Jesus and the Children (Mark 10:13-16)

    static let jesusAndTheChildren = GospelStory(
        id: "mark_10_jesus_and_children",
        title: "Let the Children Come",
        reference: "Mark 10:13-16",
        tagline: "The disciples try to send the children away. Jesus is indignant.",
        stageDirection: """
        A gathering. People are bringing their little children to Jesus for him \
        to place his hands on them and bless them. The disciples see this and \
        rebuke the parents — as if Jesus is too important, too busy, too serious \
        for children. They are about to learn otherwise.
        """,
        turns: [
            DialogueTurn(
                id: "jc1",
                speaker: .narrator,
                text: "People were bringing little children to Jesus for him to place his hands on them, but the disciples rebuked them."
            ),
            DialogueTurn(
                id: "jc2",
                speaker: .narrator,
                text: "When Jesus saw this, he was indignant."
            ),
            DialogueTurn(
                id: "jc3",
                speaker: .jesus,
                text: "Let the little children come to me, and do not hinder them, for the kingdom of God belongs to such as these."
            ),
            DialogueTurn(
                id: "jc4",
                speaker: .jesus,
                text: "Truly I tell you, anyone who will not receive the kingdom of God like a little child will never enter it."
            ),
            DialogueTurn(
                id: "jc5",
                speaker: .narrator,
                text: "And he took the children in his arms, placed his hands on them and blessed them."
            )
        ],
        reflectionPrompts: [
            "What would it look like to come to God with the openness of a child?",
            "Where have I been acting like the disciples — deciding who 'deserves' access to Jesus?",
            "What part of my faith has become too complicated, too serious, too grown-up?"
        ],
        semanticTags: ["innocence", "belonging", "simplicity", "welcome", "humility", "kingdom", "childlike"],
        imageNames: ["Sunrise", "Forest", "Waterfall", "Clouds"]
    )

    // MARK: - The Forgiven Woman (Luke 7:36-50)

    static let theForgivenWoman = GospelStory(
        id: "luke_7_forgiven_woman",
        title: "The Forgiven Woman",
        reference: "Luke 7:36-50",
        tagline: "A sinful woman anoints Jesus' feet with her tears — while a Pharisee watches and judges",
        stageDirection: """
        The home of Simon the Pharisee. A dinner. Jesus has been invited to eat — \
        perhaps out of curiosity, perhaps to test him. While they recline at the table, \
        a woman enters uninvited. She is known in the town as a sinner. She stands behind \
        Jesus at his feet, weeping. Her tears fall on his feet, and she wipes them \
        with her hair. She kisses his feet and pours perfume on them. \
        Simon watches and says nothing — but his thoughts are loud.
        """,
        turns: [
            DialogueTurn(
                id: "fw1",
                speaker: .narrator,
                text: "When one of the Pharisees invited Jesus to have dinner with him, he went to the Pharisee's house and reclined at the table."
            ),
            DialogueTurn(
                id: "fw2",
                speaker: .narrator,
                text: "A woman in that town who lived a sinful life learned that Jesus was eating at the Pharisee's house, so she came there with an alabaster jar of perfume."
            ),
            DialogueTurn(
                id: "fw3",
                speaker: .narrator,
                text: "As she stood behind him at his feet weeping, she began to wet his feet with her tears. Then she wiped them with her hair, kissed them and poured perfume on them."
            ),
            DialogueTurn(
                id: "fw4",
                speaker: .narrator,
                text: "When the Pharisee who had invited him saw this, he said to himself, \"If this man were a prophet, he would know who is touching him and what kind of woman she is — that she is a sinner.\""
            ),
            DialogueTurn(
                id: "fw5",
                speaker: .jesus,
                text: "Simon, I have something to tell you."
            ),
            DialogueTurn(
                id: "fw6",
                speaker: .named("Simon"),
                text: "Tell me, teacher."
            ),
            DialogueTurn(
                id: "fw7",
                speaker: .jesus,
                text: "Two people owed money to a certain moneylender. One owed him five hundred denarii, and the other fifty. Neither of them had the money to pay him back, so he forgave the debts of both. Now which of them will love him more?"
            ),
            DialogueTurn(
                id: "fw8",
                speaker: .named("Simon"),
                text: "I suppose the one who had the bigger debt forgiven."
            ),
            DialogueTurn(
                id: "fw9",
                speaker: .jesus,
                text: "You have judged correctly."
            ),
            DialogueTurn(
                id: "fw10",
                speaker: .narrator,
                text: "Then he turned toward the woman and said to Simon:"
            ),
            DialogueTurn(
                id: "fw11",
                speaker: .jesus,
                text: "Do you see this woman? I came into your house. You did not give me any water for my feet, but she wet my feet with her tears and wiped them with her hair. You did not give me a kiss, but this woman, from the time I entered, has not stopped kissing my feet. You did not put oil on my head, but she has poured perfume on my feet."
            ),
            DialogueTurn(
                id: "fw12",
                speaker: .jesus,
                text: "Therefore, I tell you, her many sins have been forgiven — as her great love has shown. But whoever has been forgiven little loves little."
            ),
            DialogueTurn(
                id: "fw13",
                speaker: .jesus,
                text: "Your sins are forgiven."
            ),
            DialogueTurn(
                id: "fw14",
                speaker: .narrator,
                text: "The other guests began to say among themselves, \"Who is this who even forgives sins?\""
            ),
            DialogueTurn(
                id: "fw15",
                speaker: .jesus,
                text: "Your faith has saved you; go in peace."
            )
        ],
        reflectionPrompts: [
            "Am I more like the woman — broken and desperate for grace — or like Simon, watching and judging?",
            "What would it feel like to bring my worst to Jesus and not be turned away?",
            "Where has being forgiven made me love more deeply?"
        ],
        semanticTags: ["forgiveness", "judgment", "grace", "shame", "love", "tears", "acceptance", "reputation"],
        imageNames: ["Misty", "BarnEvening", "Waterfall"]
    )

    // MARK: - Doubting Thomas (John 20:24-29)

    static let doubtingThomas = GospelStory(
        id: "john_20_doubting_thomas",
        title: "Doubting Thomas",
        reference: "John 20:24-29",
        tagline: "One disciple refuses to believe without proof — and Jesus meets him there",
        stageDirection: """
        A week after the resurrection. The disciples have told Thomas that they \
        have seen the Lord. He was not there when Jesus first appeared to them. \
        He has heard their testimony. He does not believe it. A week passes. \
        The disciples are together again, and this time Thomas is with them. \
        The doors are locked.
        """,
        turns: [
            DialogueTurn(
                id: "dt1",
                speaker: .narrator,
                text: "Now Thomas, one of the Twelve, called Didymus, was not with the disciples when Jesus came."
            ),
            DialogueTurn(
                id: "dt2",
                speaker: .named("The Disciples"),
                text: "We have seen the Lord!"
            ),
            DialogueTurn(
                id: "dt3",
                speaker: .named("Thomas"),
                text: "Unless I see the nail marks in his hands and put my finger where the nails were, and put my hand into his side, I will not believe."
            ),
            DialogueTurn(
                id: "dt4",
                speaker: .narrator,
                text: "A week later his disciples were in the house again, and Thomas was with them. Though the doors were locked, Jesus came and stood among them."
            ),
            DialogueTurn(
                id: "dt5",
                speaker: .jesus,
                text: "Peace be with you."
            ),
            DialogueTurn(
                id: "dt6",
                speaker: .narrator,
                text: "Then he said to Thomas:"
            ),
            DialogueTurn(
                id: "dt7",
                speaker: .jesus,
                text: "Put your finger here; see my hands. Reach out your hand and put it into my side. Stop doubting and believe."
            ),
            DialogueTurn(
                id: "dt8",
                speaker: .named("Thomas"),
                text: "My Lord and my God!"
            ),
            DialogueTurn(
                id: "dt9",
                speaker: .jesus,
                text: "Because you have seen me, you have believed; blessed are those who have not seen and yet have believed."
            )
        ],
        reflectionPrompts: [
            "Where am I struggling to believe without proof?",
            "What does it mean that Jesus didn't reject Thomas for doubting — he showed up for him?",
            "Is my doubt keeping me away from God, or could it actually be drawing me closer?"
        ],
        semanticTags: ["doubt", "faith", "proof", "belief", "resurrection", "honesty", "trust", "encounter"],
        imageNames: ["MistyMountains", "Sunrise", "Rocks", "PeacefulMountainsBackground"]
    )
}
