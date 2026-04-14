//
//  PrayerCatalog.swift
//  Biblewaypoint — Single source of truth for all prayer content.
//
//  Both traditional liturgical prayers and scripture-rooted composed prayers
//  live here. MomentDeckCurator, SessionCurator, and AmbientContent all
//  draw from this one place.
//

import Foundation

// MARK: - Model

struct PrayerEntry {
    let title: String
    /// Full prayer body text, ready to display.
    let body: String
    /// Optional scripture anchor shown as a reference line below the prayer.
    let reference: String?
    /// WaypointIntent raw values this entry serves. Used for intent-based rotation.
    let intents: [String]
}

// MARK: - Catalog

enum PrayerCatalog {

    // MARK: All entries (traditional + scriptural)

    static let all: [PrayerEntry] = traditional + scriptural

    // MARK: Lookup

    /// Returns every entry that maps to the given intent key.
    static func entries(for intent: String) -> [PrayerEntry] {
        all.filter { $0.intents.contains(intent) }
    }

    /// Picks one entry for the given intent using time-of-day + weekday rotation.
    static func pick(intent: String, slot: Int, weekday: Int) -> PrayerEntry {
        let pool = entries(for: intent)
        let candidates = pool.isEmpty ? all : pool
        let idx = (slot * 7 + weekday) % candidates.count
        return candidates[idx]
    }

    // MARK: - Traditional liturgical prayers

    static let traditional: [PrayerEntry] = [
        PrayerEntry(
            title: "The Lord's Prayer",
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
            reference: "Matthew 6:9–13",
            intents: ["unknown", "peace", "gratitude", "guidance", "purpose"]
        ),
        PrayerEntry(
            title: "The Serenity Prayer",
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
            reference: nil,
            intents: ["anxiety", "stress", "peace", "guidance", "doubt"]
        ),
        PrayerEntry(
            title: "The Jesus Prayer",
            body: """
Lord Jesus Christ, Son of God,
have mercy on me, a sinner.

(Repeat as often as desired)
""",
            reference: nil,
            intents: ["anxiety", "grief", "doubt", "stress"]
        ),
        PrayerEntry(
            title: "The Apostles' Creed",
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
            reference: nil,
            intents: ["doubt", "purpose", "unknown"]
        ),
        PrayerEntry(
            title: "Glory Be",
            body: """
Glory be to the Father,
and to the Son,
and to the Holy Spirit.
As it was in the beginning,
is now, and ever shall be,
world without end.
Amen.
""",
            reference: nil,
            intents: ["gratitude", "peace", "unknown"]
        )
    ]

    // MARK: - Scripture-rooted composed prayers

    static let scriptural: [PrayerEntry] = [

        // MARK: Anxiety & Fear
        PrayerEntry(
            title: "A Prayer Against Fear",
            body: """
Lord, you promise that I do not need to fear,
for you are with me.
You strengthen me and help me.
You uphold me with your righteous right hand.

In this moment I release the fear I have been carrying
and trust that you are near.
Let your presence be more real to me
than whatever I am afraid of.
Amen.
""",
            reference: "Isaiah 41:10",
            intents: ["anxiety", "stress"]
        ),
        PrayerEntry(
            title: "Cast Your Cares",
            body: """
Father, you tell me to cast all my anxiety on you
because you care for me.

So right now, I give you every worry, every fear,
every thought that will not quiet itself.
They are too heavy for me to carry alone.
Thank you that you carry them willingly.
Amen.
""",
            reference: "1 Peter 5:7",
            intents: ["anxiety", "stress"]
        ),
        PrayerEntry(
            title: "You Have Not Given Me a Spirit of Fear",
            body: """
Lord, your word says that you have not given me
a spirit of fear, but of power, love, and a sound mind.

Whatever fear has been speaking over me — it is not from you.
Today I choose to receive the spirit you have actually given:
power for what is ahead,
love that overcomes dread,
a mind that is clear and steady.
Amen.
""",
            reference: "2 Timothy 1:7",
            intents: ["anxiety", "stress", "doubt"]
        ),

        // MARK: Peace
        PrayerEntry(
            title: "The Peace That Passes Understanding",
            body: """
Lord, I bring my requests to you
with thanksgiving in my heart.

Guard my mind and heart in Christ Jesus.
Let your peace — the kind that surpasses
anything I could reason my way into —
settle over me now.
I do not need to understand it.
I just need to receive it.
Amen.
""",
            reference: "Philippians 4:6–7",
            intents: ["peace", "anxiety", "stress"]
        ),
        PrayerEntry(
            title: "Be Still",
            body: """
God, in the noise and movement of this day
I come to a quiet place with you.
Remind me that you are God —
that the world does not depend on my striving.
You are in control.
You have been from the beginning.
Help me be still and know that.
Amen.
""",
            reference: "Psalm 46:10",
            intents: ["peace", "stress", "anxiety"]
        ),
        PrayerEntry(
            title: "He Gives Rest",
            body: """
Shepherd of my soul,
you make me lie down in green pastures.
You lead me beside quiet waters.
You restore what has been depleted in me.

I stop fighting the rest you are offering.
Take me to that still place.
Restore my soul today.
Amen.
""",
            reference: "Psalm 23:2–3",
            intents: ["peace", "stress", "grief"]
        ),

        // MARK: Grief & Loss
        PrayerEntry(
            title: "When the Heart Is Broken",
            body: """
Lord, you are close to the brokenhearted.
You save those who are crushed in spirit.

I am broken right now.
I do not have words beyond that.
Just come near.
Let me feel that you have not left.
Hold what I cannot hold together.
Amen.
""",
            reference: "Psalm 34:18",
            intents: ["grief"]
        ),
        PrayerEntry(
            title: "Blessed Are Those Who Mourn",
            body: """
Jesus, you said that those who mourn will be comforted.
I am mourning.
I hold onto that promise even when I cannot feel it.

Comfort me in ways I cannot manufacture myself.
Let your Spirit be near
in the silence where words have run out.
Amen.
""",
            reference: "Matthew 5:4",
            intents: ["grief"]
        ),
        PrayerEntry(
            title: "He Will Wipe Every Tear",
            body: """
Father, your word promises a day
when you will wipe every tear from every eye —
when death and mourning and crying and pain
will be no more.

I hold onto that promise in this moment of loss.
What I feel now is real.
But it is not the final word.
You are.
Amen.
""",
            reference: "Revelation 21:4",
            intents: ["grief"]
        ),

        // MARK: Guidance & Decisions
        PrayerEntry(
            title: "A Prayer for Wisdom",
            body: """
Father, you give wisdom generously
to all who ask without finding fault.

I am asking.
I do not know the way forward clearly.
Open my mind to what I am missing.
Close the doors that are not yours.
Give me discernment that comes from you
and not just from what I want to be true.
Amen.
""",
            reference: "James 1:5",
            intents: ["guidance", "doubt"]
        ),
        PrayerEntry(
            title: "Lead Me in Your Path",
            body: """
Lord, your word is a lamp to my feet
and a light to my path.

I cannot see far ahead.
I just need enough light for the next step.
So I ask — show me what is right in front of me.
As I take that step, give me the next one.
I trust you with what I cannot yet see.
Amen.
""",
            reference: "Psalm 119:105",
            intents: ["guidance", "purpose"]
        ),
        PrayerEntry(
            title: "Trust in the Lord",
            body: """
Lord, I want to lean on my own understanding.
It feels safer than trust.
But you ask me to trust you with all my heart
and submit every part of this to you,
and you will make my path straight.

I do that now.
Not because I feel it,
but because you are worth trusting.
Amen.
""",
            reference: "Proverbs 3:5–6",
            intents: ["guidance", "doubt", "purpose"]
        ),

        // MARK: Gratitude
        PrayerEntry(
            title: "Enter His Gates with Thanksgiving",
            body: """
Lord, I come into your presence with a grateful heart.
Give thanks to you and praise your name.

For you are good,
your love endures forever,
your faithfulness continues through all generations.
Let me not take any of this for granted today.
Amen.
""",
            reference: "Psalm 100:4–5",
            intents: ["gratitude"]
        ),
        PrayerEntry(
            title: "In Everything Give Thanks",
            body: """
God, you ask me to give thanks in all circumstances —
not just the easy ones.

Even in the hard ones, there is still you.
Even in the uncertain ones, there is still your faithfulness.
Help me find what is true and good to be grateful for
right now, in this very moment.
Amen.
""",
            reference: "1 Thessalonians 5:18",
            intents: ["gratitude", "unknown"]
        ),
        PrayerEntry(
            title: "Whatever You Do, Do It for His Glory",
            body: """
Father, let everything I do today —
every word, every task, every interaction —
be done in the name of the Lord Jesus,
giving thanks to you through him.

Not for my reputation.
Not to be seen.
But as an act of worship.
Amen.
""",
            reference: "Colossians 3:17",
            intents: ["gratitude", "purpose"]
        ),

        // MARK: Strength
        PrayerEntry(
            title: "Renewed Strength",
            body: """
Lord, I am tired.
My own strength has run low.

But you promise that those who hope in you
will renew their strength —
that they will soar on wings like eagles,
run and not grow weary,
walk and not be faint.

I hope in you.
Renew what I have spent.
Amen.
""",
            reference: "Isaiah 40:31",
            intents: ["stress", "grief", "anxiety"]
        ),
        PrayerEntry(
            title: "Strong in the Lord",
            body: """
Father, Paul says he can do all things
through Christ who strengthens him.

Not through his own effort,
not through perfect conditions —
through Christ.
That same Christ lives in me.
Let his strength be made perfect in my weakness today.
Amen.
""",
            reference: "Philippians 4:13",
            intents: ["stress", "purpose", "guidance"]
        ),

        // MARK: Forgiveness
        PrayerEntry(
            title: "A Prayer for Forgiveness",
            body: """
Lord, if I confess my sins,
you are faithful and just to forgive them
and to cleanse me from all unrighteousness.

I confess to you now —
the things I have done,
the things I have left undone,
the words I should not have said,
the love I withheld.
Cleanse me. Restore me.
Amen.
""",
            reference: "1 John 1:9",
            intents: ["doubt", "grief", "unknown"]
        ),
        PrayerEntry(
            title: "Help Me Forgive",
            body: """
Jesus, you forgave from the cross.
You asked the Father to forgive the very people
who put you there.

I find it so much harder.
But I do not want to carry this weight.
Give me the grace to release
what I do not have the strength to release on my own.
Make me willing to be made willing.
Amen.
""",
            reference: "Luke 23:34",
            intents: ["grief", "stress"]
        ),

        // MARK: Purpose & Calling
        PrayerEntry(
            title: "Plans to Prosper You",
            body: """
Father, you say that you know the plans you have for me —
plans to prosper and not to harm,
plans for hope and a future.

I hold onto that when the path is unclear.
I may not see the whole picture
but you do.
Help me trust the Planner more than I need the plan.
Amen.
""",
            reference: "Jeremiah 29:11",
            intents: ["purpose", "guidance", "doubt"]
        ),
        PrayerEntry(
            title: "Not Conformed but Transformed",
            body: """
Lord, do not let me be shaped by the patterns of this world —
its values, its pace, its version of what matters.

Transform me by the renewing of my mind
so that I may know what your will is —
good, pleasing, and perfect.
Let my life be an act of worship.
Amen.
""",
            reference: "Romans 12:2",
            intents: ["purpose", "guidance"]
        ),

        // MARK: Doubt
        PrayerEntry(
            title: "Help My Unbelief",
            body: """
Lord, I believe.
Help my unbelief.

That is the most honest prayer I can pray right now.
I come to you not with certainty
but with what little faith I still have.
Take it. Work with it.
You have never turned away anyone who came to you.
Amen.
""",
            reference: "Mark 9:24",
            intents: ["doubt", "grief", "anxiety"]
        ),
        PrayerEntry(
            title: "Why Are You Downcast?",
            body: """
My soul, why are you downcast?
Why so disturbed within me?

Put your hope in God.
I will yet praise him —
my Savior and my God.

Lord, remind my soul of what it keeps forgetting:
that you are still here,
still faithful,
still worth trusting.
Amen.
""",
            reference: "Psalm 42:11",
            intents: ["doubt", "grief", "anxiety"]
        ),

        // MARK: New Beginnings / Hope
        PrayerEntry(
            title: "Behold, I Am Doing a New Thing",
            body: """
Father, you say you are doing a new thing —
that it is springing forth even now,
even when I cannot perceive it.

Open my eyes to what you are building
in the places where the old has ended.
Give me the courage to step into the new
without needing to hold onto the old.
Amen.
""",
            reference: "Isaiah 43:19",
            intents: ["purpose", "guidance", "unknown"]
        ),
        PrayerEntry(
            title: "New Every Morning",
            body: """
Lord, your mercies are new every morning.
Great is your faithfulness.

Yesterday had its weight.
But this morning is a new start.
The slate is not mine to clean — it is yours.
Help me receive this day as the gift it is.
Amen.
""",
            reference: "Lamentations 3:22–23",
            intents: ["unknown", "grief", "stress", "peace"]
        ),

        // MARK: Unknown / General
        PrayerEntry(
            title: "You Are Not Alone",
            body: """
Lord, you take hold of my right hand
and say to me: Do not fear. I will help you.

Right now that is enough.
I do not need all the answers.
I just need your hand.
Thank you that you never let go.
Amen.
""",
            reference: "Isaiah 41:13",
            intents: ["unknown", "anxiety", "grief"]
        ),
        PrayerEntry(
            title: "Morning Offering",
            body: """
Lord, this day is yours before it is mine.
I give you my first thoughts,
my plans,
my fears about what today might bring.

Whatever happens, let me be someone
who reflects you in how I love,
how I work,
and how I rest.
Amen.
""",
            reference: nil,
            intents: ["unknown", "gratitude", "purpose"]
        )
    ]
}
