//
//  PrayerTypeToScripture.swift
//  BibleWaypoint
//
//  Mapping of prayer types to Scripture references
//  Uses actual Bible verses and prayers from Scripture
//

import Foundation

/// Scripture reference for a prayer type
struct ScriptureReference {
    let reference: String  // e.g., "Isaiah 41:10"
    let book: String
    let chapter: Int
    let verseStart: Int
    let verseEnd: Int?
    let isDirectPrayer: Bool  // True if it's an actual prayer from the Bible (like Psalms)
    let context: String?  // Optional historical context
    
    init(
        reference: String,
        book: String,
        chapter: Int,
        verseStart: Int,
        verseEnd: Int? = nil,
        isDirectPrayer: Bool = false,
        context: String? = nil
    ) {
        self.reference = reference
        self.book = book
        self.chapter = chapter
        self.verseStart = verseStart
        self.verseEnd = verseEnd
        self.isDirectPrayer = isDirectPrayer
        self.context = context
    }
}

/// Mapping of prayer types to Scripture references
enum PrayerTypeToScripture {
    
    // MARK: - Emotional Prayers
    
    static let fear: [ScriptureReference] = [
        ScriptureReference(
            reference: "Isaiah 41:10",
            book: "Isaiah",
            chapter: 41,
            verseStart: 10,
            context: "God's promise to Israel during exile"
        ),
        ScriptureReference(
            reference: "Psalms 23:4",
            book: "Psalms",
            chapter: 23,
            verseStart: 4,
            isDirectPrayer: true,
            context: "A psalm of David"
        ),
        ScriptureReference(
            reference: "2 Timothy 1:7",
            book: "2 Timothy",
            chapter: 1,
            verseStart: 7
        ),
        ScriptureReference(
            reference: "Psalms 27:1",
            book: "Psalms",
            chapter: 27,
            verseStart: 1,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Psalms 56:3",
            book: "Psalms",
            chapter: 56,
            verseStart: 3,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Joshua 1:9",
            book: "Joshua",
            chapter: 1,
            verseStart: 9,
            context: "God's command to Joshua before entering the Promised Land"
        ),
        ScriptureReference(
            reference: "Psalms 91:4-5",
            book: "Psalms",
            chapter: 91,
            verseStart: 4,
            verseEnd: 5,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Deuteronomy 31:6",
            book: "Deuteronomy",
            chapter: 31,
            verseStart: 6
        )
    ]
    
    static let hope: [ScriptureReference] = [
        ScriptureReference(
            reference: "Romans 15:13",
            book: "Romans",
            chapter: 15,
            verseStart: 13
        ),
        ScriptureReference(
            reference: "Jeremiah 29:11",
            book: "Jeremiah",
            chapter: 29,
            verseStart: 11,
            context: "God's promise to exiles in Babylon"
        ),
        ScriptureReference(
            reference: "Psalms 42:11",
            book: "Psalms",
            chapter: 42,
            verseStart: 11,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Romans 8:24-25",
            book: "Romans",
            chapter: 8,
            verseStart: 24,
            verseEnd: 25
        ),
        ScriptureReference(
            reference: "Psalms 130:5",
            book: "Psalms",
            chapter: 130,
            verseStart: 5,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Lamentations 3:24-25",
            book: "Lamentations",
            chapter: 3,
            verseStart: 24,
            verseEnd: 25
        ),
        ScriptureReference(
            reference: "Hebrews 11:1",
            book: "Hebrews",
            chapter: 11,
            verseStart: 1
        ),
        ScriptureReference(
            reference: "Psalms 31:24",
            book: "Psalms",
            chapter: 31,
            verseStart: 24,
            isDirectPrayer: true
        )
    ]
    
    static let thankfulness: [ScriptureReference] = [
        ScriptureReference(
            reference: "1 Thessalonians 5:18",
            book: "1 Thessalonians",
            chapter: 5,
            verseStart: 18
        ),
        ScriptureReference(
            reference: "Psalms 100:4",
            book: "Psalms",
            chapter: 100,
            verseStart: 4,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Psalms 107:1",
            book: "Psalms",
            chapter: 107,
            verseStart: 1,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Colossians 3:15",
            book: "Colossians",
            chapter: 3,
            verseStart: 15
        ),
        ScriptureReference(
            reference: "Psalms 95:2",
            book: "Psalms",
            chapter: 95,
            verseStart: 2,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Philippians 4:6",
            book: "Philippians",
            chapter: 4,
            verseStart: 6
        ),
        ScriptureReference(
            reference: "Psalms 136:1",
            book: "Psalms",
            chapter: 136,
            verseStart: 1,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Ephesians 5:20",
            book: "Ephesians",
            chapter: 5,
            verseStart: 20
        )
    ]
    
    static let peace: [ScriptureReference] = [
        ScriptureReference(
            reference: "Philippians 4:6-7",
            book: "Philippians",
            chapter: 4,
            verseStart: 6,
            verseEnd: 7
        ),
        ScriptureReference(
            reference: "John 14:27",
            book: "John",
            chapter: 14,
            verseStart: 27,
            context: "Jesus' words to His disciples before His death"
        ),
        ScriptureReference(
            reference: "Isaiah 26:3",
            book: "Isaiah",
            chapter: 26,
            verseStart: 3
        ),
        ScriptureReference(
            reference: "Psalms 29:11",
            book: "Psalms",
            chapter: 29,
            verseStart: 11,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Colossians 3:15",
            book: "Colossians",
            chapter: 3,
            verseStart: 15
        ),
        ScriptureReference(
            reference: "Romans 15:33",
            book: "Romans",
            chapter: 15,
            verseStart: 33
        ),
        ScriptureReference(
            reference: "Numbers 6:24-26",
            book: "Numbers",
            chapter: 6,
            verseStart: 24,
            verseEnd: 26,
            context: "The priestly blessing"
        ),
        ScriptureReference(
            reference: "Psalms 85:8",
            book: "Psalms",
            chapter: 85,
            verseStart: 8,
            isDirectPrayer: true
        )
    ]
    
    static let strength: [ScriptureReference] = [
        ScriptureReference(
            reference: "Philippians 4:13",
            book: "Philippians",
            chapter: 4,
            verseStart: 13
        ),
        ScriptureReference(
            reference: "Isaiah 40:31",
            book: "Isaiah",
            chapter: 40,
            verseStart: 31
        ),
        ScriptureReference(
            reference: "Ephesians 6:10",
            book: "Ephesians",
            chapter: 6,
            verseStart: 10
        ),
        ScriptureReference(
            reference: "Psalms 46:1",
            book: "Psalms",
            chapter: 46,
            verseStart: 1,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Joshua 1:9",
            book: "Joshua",
            chapter: 1,
            verseStart: 9
        ),
        ScriptureReference(
            reference: "2 Corinthians 12:9",
            book: "2 Corinthians",
            chapter: 12,
            verseStart: 9
        ),
        ScriptureReference(
            reference: "Psalms 28:7",
            book: "Psalms",
            chapter: 28,
            verseStart: 7,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Exodus 15:2",
            book: "Exodus",
            chapter: 15,
            verseStart: 2
        )
    ]
    
    static let forgiveness: [ScriptureReference] = [
        ScriptureReference(
            reference: "1 John 1:9",
            book: "1 John",
            chapter: 1,
            verseStart: 9
        ),
        ScriptureReference(
            reference: "Matthew 6:14-15",
            book: "Matthew",
            chapter: 6,
            verseStart: 14,
            verseEnd: 15,
            context: "From the Sermon on the Mount"
        ),
        ScriptureReference(
            reference: "Colossians 3:13",
            book: "Colossians",
            chapter: 3,
            verseStart: 13
        ),
        ScriptureReference(
            reference: "Psalms 103:12",
            book: "Psalms",
            chapter: 103,
            verseStart: 12,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Ephesians 4:32",
            book: "Ephesians",
            chapter: 4,
            verseStart: 32
        ),
        ScriptureReference(
            reference: "Psalms 32:5",
            book: "Psalms",
            chapter: 32,
            verseStart: 5,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Luke 23:34",
            book: "Luke",
            chapter: 23,
            verseStart: 34,
            context: "Jesus' prayer from the cross"
        ),
        ScriptureReference(
            reference: "Micah 7:18",
            book: "Micah",
            chapter: 7,
            verseStart: 18
        )
    ]
    
    static let guidance: [ScriptureReference] = [
        ScriptureReference(
            reference: "Proverbs 3:5-6",
            book: "Proverbs",
            chapter: 3,
            verseStart: 5,
            verseEnd: 6
        ),
        ScriptureReference(
            reference: "Psalms 25:9",
            book: "Psalms",
            chapter: 25,
            verseStart: 9,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Isaiah 30:21",
            book: "Isaiah",
            chapter: 30,
            verseStart: 21
        ),
        ScriptureReference(
            reference: "James 1:5",
            book: "James",
            chapter: 1,
            verseStart: 5
        ),
        ScriptureReference(
            reference: "Psalms 143:10",
            book: "Psalms",
            chapter: 143,
            verseStart: 10,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "John 16:13",
            book: "John",
            chapter: 16,
            verseStart: 13,
            context: "Jesus' promise of the Holy Spirit"
        ),
        ScriptureReference(
            reference: "Psalms 119:105",
            book: "Psalms",
            chapter: 119,
            verseStart: 105,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Romans 12:2",
            book: "Romans",
            chapter: 12,
            verseStart: 2
        )
    ]
    
    static let grief: [ScriptureReference] = [
        ScriptureReference(
            reference: "Matthew 5:4",
            book: "Matthew",
            chapter: 5,
            verseStart: 4,
            context: "From the Beatitudes"
        ),
        ScriptureReference(
            reference: "Psalms 34:18",
            book: "Psalms",
            chapter: 34,
            verseStart: 18,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Revelation 21:4",
            book: "Revelation",
            chapter: 21,
            verseStart: 4
        ),
        ScriptureReference(
            reference: "2 Corinthians 1:3-4",
            book: "2 Corinthians",
            chapter: 1,
            verseStart: 3,
            verseEnd: 4
        )
    ]
    
    static let healing: [ScriptureReference] = [
        ScriptureReference(
            reference: "James 5:14-15",
            book: "James",
            chapter: 5,
            verseStart: 14,
            verseEnd: 15
        ),
        ScriptureReference(
            reference: "Psalms 103:3",
            book: "Psalms",
            chapter: 103,
            verseStart: 3,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Jeremiah 17:14",
            book: "Jeremiah",
            chapter: 17,
            verseStart: 14
        ),
        ScriptureReference(
            reference: "Isaiah 53:5",
            book: "Isaiah",
            chapter: 53,
            verseStart: 5,
            context: "Prophesy of Christ's suffering for our healing"
        )
    ]
    
    // MARK: - Life-Based Prayers
    
    static let illness: [ScriptureReference] = [
        ScriptureReference(
            reference: "Psalms 41:3",
            book: "Psalms",
            chapter: 41,
            verseStart: 3,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Exodus 15:26",
            book: "Exodus",
            chapter: 15,
            verseStart: 26
        ),
        ScriptureReference(
            reference: "3 John 1:2",
            book: "3 John",
            chapter: 1,
            verseStart: 2
        ),
        ScriptureReference(
            reference: "Psalms 30:2",
            book: "Psalms",
            chapter: 30,
            verseStart: 2,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Jeremiah 17:14",
            book: "Jeremiah",
            chapter: 17,
            verseStart: 14
        ),
        ScriptureReference(
            reference: "Psalms 103:3",
            book: "Psalms",
            chapter: 103,
            verseStart: 3,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "James 5:15",
            book: "James",
            chapter: 5,
            verseStart: 15
        ),
        ScriptureReference(
            reference: "Isaiah 53:5",
            book: "Isaiah",
            chapter: 53,
            verseStart: 5,
            context: "Prophesy of Christ's suffering for our healing"
        )
    ]
    
    static let travel: [ScriptureReference] = [
        ScriptureReference(
            reference: "Psalms 121:8",
            book: "Psalms",
            chapter: 121,
            verseStart: 8,
            isDirectPrayer: true,
            context: "A song of degrees"
        ),
        ScriptureReference(
            reference: "Proverbs 16:9",
            book: "Proverbs",
            chapter: 16,
            verseStart: 9
        ),
        ScriptureReference(
            reference: "Joshua 1:9",
            book: "Joshua",
            chapter: 1,
            verseStart: 9,
            context: "God's command to Joshua before entering the Promised Land"
        ),
        ScriptureReference(
            reference: "Psalms 91:11-12",
            book: "Psalms",
            chapter: 91,
            verseStart: 11,
            verseEnd: 12,
            isDirectPrayer: true
        ),
        ScriptureReference(
            reference: "Proverbs 3:23",
            book: "Proverbs",
            chapter: 3,
            verseStart: 23
        ),
        ScriptureReference(
            reference: "Jeremiah 29:11",
            book: "Jeremiah",
            chapter: 29,
            verseStart: 11,
            context: "God's promise to exiles"
        ),
        ScriptureReference(
            reference: "Psalms 139:9-10",
            book: "Psalms",
            chapter: 139,
            verseStart: 9,
            verseEnd: 10,
            isDirectPrayer: true
        )
    ]
    
    static let marriage: [ScriptureReference] = [
        ScriptureReference(
            reference: "Ephesians 5:25",
            book: "Ephesians",
            chapter: 5,
            verseStart: 25
        ),
        ScriptureReference(
            reference: "1 Corinthians 13:4-7",
            book: "1 Corinthians",
            chapter: 13,
            verseStart: 4,
            verseEnd: 7,
            context: "The love chapter"
        ),
        ScriptureReference(
            reference: "Genesis 2:24",
            book: "Genesis",
            chapter: 2,
            verseStart: 24
        ),
        ScriptureReference(
            reference: "Ecclesiastes 4:9-12",
            book: "Ecclesiastes",
            chapter: 4,
            verseStart: 9,
            verseEnd: 12
        ),
        ScriptureReference(
            reference: "Colossians 3:14",
            book: "Colossians",
            chapter: 3,
            verseStart: 14
        ),
        ScriptureReference(
            reference: "Ephesians 5:22-24",
            book: "Ephesians",
            chapter: 5,
            verseStart: 22,
            verseEnd: 24
        ),
        ScriptureReference(
            reference: "Song of Solomon 8:6-7",
            book: "Song of Solomon",
            chapter: 8,
            verseStart: 6,
            verseEnd: 7
        ),
        ScriptureReference(
            reference: "Hebrews 13:4",
            book: "Hebrews",
            chapter: 13,
            verseStart: 4
        )
    ]
    
    static let work: [ScriptureReference] = [
        ScriptureReference(
            reference: "Colossians 3:23",
            book: "Colossians",
            chapter: 3,
            verseStart: 23
        ),
        ScriptureReference(
            reference: "Proverbs 16:3",
            book: "Proverbs",
            chapter: 16,
            verseStart: 3
        ),
        ScriptureReference(
            reference: "Ecclesiastes 9:10",
            book: "Ecclesiastes",
            chapter: 9,
            verseStart: 10
        ),
        ScriptureReference(
            reference: "1 Corinthians 10:31",
            book: "1 Corinthians",
            chapter: 10,
            verseStart: 31
        ),
        ScriptureReference(
            reference: "Proverbs 10:4",
            book: "Proverbs",
            chapter: 10,
            verseStart: 4
        ),
        ScriptureReference(
            reference: "2 Thessalonians 3:10",
            book: "2 Thessalonians",
            chapter: 3,
            verseStart: 10
        ),
        ScriptureReference(
            reference: "Proverbs 22:29",
            book: "Proverbs",
            chapter: 22,
            verseStart: 29
        ),
        ScriptureReference(
            reference: "Philippians 4:19",
            book: "Philippians",
            chapter: 4,
            verseStart: 19
        )
    ]
    
    static let family: [ScriptureReference] = [
        ScriptureReference(
            reference: "Psalms 127:3",
            book: "Psalms",
            chapter: 127,
            verseStart: 3,
            isDirectPrayer: true,
            context: "A song of degrees"
        ),
        ScriptureReference(
            reference: "Proverbs 22:6",
            book: "Proverbs",
            chapter: 22,
            verseStart: 6
        ),
        ScriptureReference(
            reference: "Deuteronomy 6:6-7",
            book: "Deuteronomy",
            chapter: 6,
            verseStart: 6,
            verseEnd: 7
        ),
        ScriptureReference(
            reference: "Ephesians 6:1-4",
            book: "Ephesians",
            chapter: 6,
            verseStart: 1,
            verseEnd: 4
        )
    ]
    
    static let exams: [ScriptureReference] = [
        ScriptureReference(
            reference: "James 1:5",
            book: "James",
            chapter: 1,
            verseStart: 5
        ),
        ScriptureReference(
            reference: "Proverbs 2:6",
            book: "Proverbs",
            chapter: 2,
            verseStart: 6
        ),
        ScriptureReference(
            reference: "Isaiah 40:31",
            book: "Isaiah",
            chapter: 40,
            verseStart: 31
        ),
        ScriptureReference(
            reference: "Philippians 4:13",
            book: "Philippians",
            chapter: 4,
            verseStart: 13
        )
    ]
    
    static let newBeginnings: [ScriptureReference] = [
        ScriptureReference(
            reference: "Isaiah 43:19",
            book: "Isaiah",
            chapter: 43,
            verseStart: 19
        ),
        ScriptureReference(
            reference: "2 Corinthians 5:17",
            book: "2 Corinthians",
            chapter: 5,
            verseStart: 17
        ),
        ScriptureReference(
            reference: "Lamentations 3:22-23",
            book: "Lamentations",
            chapter: 3,
            verseStart: 22,
            verseEnd: 23
        ),
        ScriptureReference(
            reference: "Philippians 3:13-14",
            book: "Philippians",
            chapter: 3,
            verseStart: 13,
            verseEnd: 14
        )
    ]
    
    /// Get Scripture references for a prayer type
    static func getReferences(for prayerType: String) -> [ScriptureReference] {
        switch prayerType {
        // Emotional categories
        case PrayerType.Emotional.anxietyAndFear:
            return fear
        case PrayerType.Emotional.gratitudeAndJoy:
            return thankfulness
        case PrayerType.Emotional.griefAndLoss:
            return grief
        case PrayerType.Emotional.stressAndOverwhelm:
            return peace  // Map to peace as closest match
        case PrayerType.Emotional.depressionAndDiscouragement:
            return hope  // Map to hope as closest match
        case PrayerType.Emotional.loneliness:
            return hope  // Map to hope as closest match
        case PrayerType.Emotional.angerAndResentment:
            return forgiveness  // Map to forgiveness as closest match
        case PrayerType.Emotional.guiltAndShame:
            return forgiveness  // Map to forgiveness as closest match
        
        // Life Stage categories
        case PrayerType.LifeStage.illnessAndHealthStruggles:
            return illness
        case PrayerType.LifeStage.marriageAndRelationships:
            return marriage
        case PrayerType.LifeStage.careerAndWork:
            return work
        case PrayerType.LifeStage.studentLife:
            return exams
        case PrayerType.LifeStage.parenting:
            return family  // Map to family as closest match
        case PrayerType.LifeStage.pregnancyAndNewBaby:
            return newBeginnings  // Map to newBeginnings as closest match
        case PrayerType.LifeStage.retirementAndAging:
            return newBeginnings  // Map to newBeginnings as closest match
        case PrayerType.LifeStage.financialStruggle:
            return work  // Map to work as closest match
        
        // Life Transitions categories
        case PrayerType.LifeTransitions.newBeginnings:
            return newBeginnings
        case PrayerType.LifeTransitions.movingRelocation:
            return travel
        case PrayerType.LifeTransitions.forgivenessSeekingOrGiving:
            return forgiveness
        case PrayerType.LifeTransitions.facingDifficultDecisions:
            return guidance
        case PrayerType.LifeTransitions.addictionAndRecovery:
            return healing  // Map to healing as closest match
        case PrayerType.LifeTransitions.purposeAndCalling:
            return guidance  // Map to guidance as closest match
        
        // Special Circumstances categories - map to closest existing references
        case PrayerType.SpecialCircumstances.traumaAndPTSD:
            return grief  // Map to grief as closest match
        case PrayerType.SpecialCircumstances.divorceAndSeparation:
            return marriage  // Map to marriage as closest match
        case PrayerType.SpecialCircumstances.caregiving:
            return family  // Map to family as closest match
        case PrayerType.SpecialCircumstances.celebratingSuccess:
            return thankfulness  // Map to thankfulness as closest match
        
        // Legacy support for old category names (for migration period)
        case "Fear":
            return fear
        case "Hope":
            return hope
        case "Thankfulness":
            return thankfulness
        case "Peace":
            return peace
        case "Strength":
            return strength
        case "Forgiveness":
            return forgiveness
        case "Guidance":
            return guidance
        case "Grief":
            return grief
        case "Healing":
            return healing
        case "Illness":
            return illness
        case "Travel":
            return travel
        case "Marriage":
            return marriage
        case "Work":
            return work
        case "Family":
            return family
        case "Exams":
            return exams
        case "NewBeginnings":
            return newBeginnings
        
        default:
            return []
        }
    }
}

