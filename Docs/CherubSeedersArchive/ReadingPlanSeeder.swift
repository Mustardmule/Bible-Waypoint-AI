//
//  ReadingPlanSeeder.swift
//  BibleWaypoint
//
//  Service to seed reading plan templates
//

import Foundation

final class ReadingPlanSeeder {
    static let shared = ReadingPlanSeeder()
    
    private init() {}
    
    func seedReadingPlans(
        repository: ReadingPlanRepository,
        prayerRepository: PrayerRepository,
        storyRepository: BibleStoryRepository
    ) async throws {
        print("[ReadingPlanSeeder] 🌱 Starting to seed reading plans...")
        
        // Get existing prayers and stories to reference
        let allPrayers = try prayerRepository.readAll()
        let allStories = try storyRepository.readAll()
        
        let plans = getAllPlans(prayers: allPrayers, stories: allStories)
        var seededCount = 0
        
        for plan in plans {
            // Check if plan already exists by title
            let existing = try repository.readAll()
            if let existingPlan = existing.first(where: { $0.title == plan.title }) {
                // Plan exists - update it
                let dbId = existingPlan.id.uuidString
                print("[ReadingPlanSeeder] 🔄 Updating plan: \(plan.title) with \(plan.days.count) days")
                try repository.update(plan, dbId: dbId)
                seededCount += 1
            } else {
                // Plan doesn't exist - create it
                print("[ReadingPlanSeeder] ✅ Creating plan: \(plan.title) with \(plan.days.count) days")
                _ = try repository.create(plan)
                seededCount += 1
            }
        }
        
        print("[ReadingPlanSeeder] ✅ Processed \(seededCount) reading plans")
    }
    
    private func getAllPlans(prayers: [Prayer], stories: [BibleStory]) -> [ReadingPlan] {
        var plans: [ReadingPlan] = []
        
        // Emotional Category Plans
        plans.append(createGriefAndLossPlan(prayers: prayers, stories: stories))
        plans.append(createAnxietyAndFearPlan(prayers: prayers, stories: stories))
        plans.append(createGratitudeAndJoyPlan(prayers: prayers, stories: stories))
        plans.append(createStressAndOverwhelmPlan(prayers: prayers, stories: stories))
        plans.append(createDepressionAndDiscouragementPlan(prayers: prayers, stories: stories))
        plans.append(createLonelinessPlan(prayers: prayers, stories: stories))
        plans.append(createAngerAndResentmentPlan(prayers: prayers, stories: stories))
        plans.append(createGuiltAndShamePlan(prayers: prayers, stories: stories))
        
        // Life Stage Plans
        plans.append(createMarriagePlan(prayers: prayers, stories: stories))
        plans.append(createParentingPlan(prayers: prayers, stories: stories))
        plans.append(createCareerPlan(prayers: prayers, stories: stories))
        plans.append(createPregnancyAndNewBabyPlan(prayers: prayers, stories: stories))
        plans.append(createStudentLifePlan(prayers: prayers, stories: stories))
        plans.append(createRetirementAndAgingPlan(prayers: prayers, stories: stories))
        plans.append(createIllnessAndHealthStrugglesPlan(prayers: prayers, stories: stories))
        plans.append(createFinancialStrugglePlan(prayers: prayers, stories: stories))
        
        // Life Transitions Plans
        plans.append(createNewBeginningsPlan(prayers: prayers, stories: stories))
        plans.append(createFacingDecisionsPlan(prayers: prayers, stories: stories))
        plans.append(createMovingRelocationPlan(prayers: prayers, stories: stories))
        plans.append(createAddictionAndRecoveryPlan(prayers: prayers, stories: stories))
        plans.append(createForgivenessPlan(prayers: prayers, stories: stories))
        plans.append(createPurposeAndCallingPlan(prayers: prayers, stories: stories))
        
        // Special Circumstances Plans
        plans.append(createTraumaPlan(prayers: prayers, stories: stories))
        plans.append(createDivorceAndSeparationPlan(prayers: prayers, stories: stories))
        plans.append(createCaregivingPlan(prayers: prayers, stories: stories))
        plans.append(createCelebratingSuccessPlan(prayers: prayers, stories: stories))
        
        // Advanced Difficulty Plans
        plans.append(createAdvancedStudyPlan(prayers: prayers, stories: stories))
        
        // Testament-Specific Plans
        plans.append(createOldTestamentPlan(prayers: prayers, stories: stories))
        plans.append(createNewTestamentPlan(prayers: prayers, stories: stories))
        
        return plans
    }
    
    // MARK: - Helper Methods to Find Content
    
    private func findPrayersByCategory(_ category: String, in prayers: [Prayer]) -> [Prayer] {
        return prayers.filter { prayer in
            prayer.tags.contains(category)
        }
    }
    
    private func findStoriesByCategory(_ category: String, in stories: [BibleStory]) -> [BibleStory] {
        return stories.filter { story in
            story.category.contains(category)
        }
    }
    
    private func findPrayerByTitle(_ title: String, in prayers: [Prayer]) -> Prayer? {
        return prayers.first { $0.title.localizedCaseInsensitiveContains(title) }
    }
    
    private func findStoryByTitle(_ title: String, in stories: [BibleStory]) -> BibleStory? {
        return stories.first { $0.title.localizedCaseInsensitiveContains(title) }
    }
    
    // MARK: - Plan Creators
    
    private func createGriefAndLossPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.griefAndLoss]
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.griefAndLoss, in: prayers)
        let relevantStories = findStoriesByCategory("comfort", in: stories) + findStoriesByCategory("grief", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: God is Your Refuge
        days.append(PlanDay(
            dayNumber: 1,
            title: "God is Your Refuge",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 46:1-3", text: nil),
                    PlanScriptureReference(reference: "Psalm 34:18", text: nil)
                ],
                stories: relevantStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "In your deepest moments of loss, God is near. He is your refuge and strength, an ever-present help in trouble. The Lord is close to the brokenhearted.",
                verses: [
                    VerseReference(reference: "Isaiah 41:10", text: "Fear thou not; for I am with thee: be not dismayed; for I am thy God: I will strengthen thee; yea, I will help thee; yea, I will uphold thee with the right hand of my righteousness.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Psalms", chapter: 46, description: "Read Psalm 46 for comfort and strength"),
                    BibleReadingReference(book: "Psalms", chapter: 23, description: "Read Psalm 23 - The Lord is my shepherd"),
                    BibleReadingReference(book: "Matthew", chapter: 5, description: "Read the Beatitudes - 'Blessed are those who mourn, for they will be comforted'")
                ]
            )
        ))
        
        // Day 2: Comfort in Mourning
        days.append(PlanDay(
            dayNumber: 2,
            title: "Comfort in Mourning",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Matthew 5:4", text: nil),
                    PlanScriptureReference(reference: "2 Corinthians 1:3-4", text: nil)
                ],
                stories: relevantStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Blessed are those who mourn, for they will be comforted. God comforts us in our troubles so that we can comfort others.",
                verses: [
                    VerseReference(reference: "Revelation 21:4", text: "And God shall wipe away all tears from their eyes; and there shall be no more death, neither sorrow, nor crying, neither shall there be any more pain: for the former things are passed away.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "2 Corinthians", chapter: 1, description: "Read about God's comfort in times of trouble")
                ]
            )
        ))
        
        // Day 3: Hope Beyond the Grave
        days.append(PlanDay(
            dayNumber: 3,
            title: "Hope Beyond the Grave",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "1 Thessalonians 4:13-14", text: nil),
                    PlanScriptureReference(reference: "John 11:25-26", text: nil)
                ],
                stories: findStoryByTitle("Lazarus", in: stories).map { story in
                    [StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)]
                } ?? [],
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "We do not grieve as those without hope. Jesus is the resurrection and the life. Those who believe in Him will live, even though they die.",
                verses: [
                    VerseReference(reference: "1 Corinthians 15:54-55", text: "So when this corruptible shall have put on incorruption, and this mortal shall have put on immortality, then shall be brought to pass the saying that is written, Death is swallowed up in victory. O death, where is thy sting? O grave, where is thy victory?", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "John", chapter: 11, description: "Read about Jesus raising Lazarus from the dead"),
                    BibleReadingReference(book: "1 Corinthians", chapter: 15, description: "Read about the resurrection and victory over death")
                ]
            )
        ))
        
        // Day 4: Casting Your Cares
        days.append(PlanDay(
            dayNumber: 4,
            title: "Casting Your Cares",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "1 Peter 5:7", text: nil),
                    PlanScriptureReference(reference: "Psalm 55:22", text: nil)
                ],
                stories: relevantStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(3).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Cast all your anxiety on Him because He cares for you. Give your burdens to the Lord, and He will sustain you.",
                verses: [
                    VerseReference(reference: "Psalm 23:4", text: "Yea, though I walk through the valley of the shadow of death, I will fear no evil: for thou art with me; thy rod and thy staff they comfort me.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Psalms", chapter: 55, description: "Read about casting your cares on the Lord")
                ]
            )
        ))
        
        // Day 5: Eternal Perspective
        days.append(PlanDay(
            dayNumber: 5,
            title: "Eternal Perspective",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "2 Corinthians 4:16-18", text: nil),
                    PlanScriptureReference(reference: "Romans 8:18", text: nil)
                ],
                stories: relevantStories.dropFirst(3).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(4).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Our present troubles are small and won't last long, but they produce for us a glory that vastly outweighs them. Fix your eyes on what is eternal.",
                verses: [
                    VerseReference(reference: "Philippians 3:20-21", text: "For our conversation is in heaven; from whence also we look for the Saviour, the Lord Jesus Christ: Who shall change our vile body, that it may be fashioned like unto his glorious body, according to the working whereby he is able even to subdue all things unto himself.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "2 Corinthians", chapter: 4, description: "Read about fixing your eyes on what is eternal"),
                    BibleReadingReference(book: "Revelation", chapter: 21, description: "Read about the new heaven and new earth")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Finding Peace in Hard Times",
            description: "A 5-day journey through Scripture and prayer to find peace and comfort during seasons of grief and loss",
            category: category,
            duration: 5,
            difficulty: "beginner",
            testament: "both",
            tags: ["peace", "comfort", "grief"],
            days: days
        )
    }
    
    private func createAnxietyAndFearPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.anxietyAndFear]
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.anxietyAndFear, in: prayers)
        let jesusCalmsStorm = findStoryByTitle("calms", in: stories)
        let fearStories = findStoriesByCategory("fear", in: stories) + findStoriesByCategory("peace", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Peace Over Worry
        days.append(PlanDay(
            dayNumber: 1,
            title: "Peace Over Worry",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Philippians 4:6-7", text: nil),
                    PlanScriptureReference(reference: "Isaiah 26:3", text: nil)
                ],
                stories: jesusCalmsStorm.map { story in
                    [StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)]
                } ?? [],
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Do not be anxious about anything, but in every situation, by prayer and petition, with thanksgiving, present your requests to God. The peace of God will guard your heart.",
                verses: [
                    VerseReference(reference: "1 Peter 5:7", text: "Casting all your care upon him; for he careth for you.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 6, description: "Read Jesus' teaching on not worrying - 'Do not worry about tomorrow'"),
                    BibleReadingReference(book: "Matthew", chapter: 14, description: "Read about Jesus walking on water and calming fears")
                ]
            )
        ))
        
        // Day 2: Trusting God's Strength
        days.append(PlanDay(
            dayNumber: 2,
            title: "Trusting God's Strength",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Isaiah 41:10", text: nil),
                    PlanScriptureReference(reference: "Joshua 1:9", text: nil)
                ],
                stories: fearStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "God has not given us a spirit of fear, but of power, love, and self-discipline. Be strong and courageous, for the Lord your God is with you.",
                verses: [
                    VerseReference(reference: "2 Timothy 1:7", text: "For God hath not given us the spirit of fear; but of power, and of love, and of a sound mind.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Mark", chapter: 4, description: "Read about Jesus calming the storm - 'Peace, be still'")
                ]
            )
        ))
        
        // Day 3: God is Our Refuge
        days.append(PlanDay(
            dayNumber: 3,
            title: "God is Our Refuge",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 91:1-4", text: nil),
                    PlanScriptureReference(reference: "Psalm 27:1", text: nil)
                ],
                stories: fearStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Whoever dwells in the shelter of the Most High will rest in the shadow of the Almighty. The Lord is your light and your salvation—whom shall you fear?",
                verses: [
                    VerseReference(reference: "Psalm 46:1", text: "God is our refuge and strength, a very present help in trouble.", type: "memory-verse")
                ]
            )
        ))
        
        // Day 4: Perfect Love Casts Out Fear
        days.append(PlanDay(
            dayNumber: 4,
            title: "Perfect Love Casts Out Fear",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "1 John 4:18", text: nil),
                    PlanScriptureReference(reference: "Romans 8:15", text: nil)
                ],
                stories: fearStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(3).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "There is no fear in love. Perfect love drives out fear. You have received the Spirit of adoption, not a spirit of fear.",
                verses: [
                    VerseReference(reference: "Psalm 56:3", text: "What time I am afraid, I will trust in thee.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "John", chapter: 14, description: "Read Jesus' words of comfort - 'Do not let your hearts be troubled'")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Overcoming Anxiety and Fear",
            description: "A 4-day journey through Scripture to find peace and overcome anxiety",
            category: category,
            duration: 4,
            difficulty: "beginner",
            testament: "both",
            tags: ["anxiety", "fear", "peace"],
            days: days
        )
    }
    
    private func createGratitudeAndJoyPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.gratitudeAndJoy]
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.gratitudeAndJoy, in: prayers)
        let joyStories = findStoriesByCategory("joy", in: stories) + findStoriesByCategory("thanksgiving", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Give Thanks in All Circumstances
        days.append(PlanDay(
            dayNumber: 1,
            title: "Give Thanks in All Circumstances",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "1 Thessalonians 5:18", text: nil),
                    PlanScriptureReference(reference: "Psalm 100:4", text: nil)
                ],
                stories: joyStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Give thanks in all circumstances, for this is God's will for you. Enter His gates with thanksgiving and His courts with praise.",
                verses: [
                    VerseReference(reference: "Psalm 136:1", text: "O give thanks unto the Lord; for he is good: for his mercy endureth for ever.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Luke", chapter: 15, description: "Read Jesus' parable of the prodigal son - a story of joy and celebration"),
                    BibleReadingReference(book: "Matthew", chapter: 5, description: "Read the Beatitudes - Jesus' teaching on blessedness and joy")
                ]
            )
        ))
        
        // Day 2: Rejoice Always
        days.append(PlanDay(
            dayNumber: 2,
            title: "Rejoice Always",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Philippians 4:4", text: nil),
                    PlanScriptureReference(reference: "Psalm 16:11", text: nil)
                ],
                stories: joyStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Rejoice in the Lord always. I will say it again: Rejoice! In Your presence is fullness of joy.",
                verses: [
                    VerseReference(reference: "Nehemiah 8:10", text: "The joy of the Lord is your strength.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "John", chapter: 15, description: "Read Jesus' teaching on abiding in Him - 'My joy may be in you'")
                ]
            )
        ))
        
        // Day 3: Count Your Blessings
        days.append(PlanDay(
            dayNumber: 3,
            title: "Count Your Blessings",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Ephesians 1:3", text: nil),
                    PlanScriptureReference(reference: "James 1:17", text: nil)
                ],
                stories: joyStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Praise be to the God and Father of our Lord Jesus Christ, who has blessed us with every spiritual blessing. Every good and perfect gift is from above.",
                verses: [
                    VerseReference(reference: "Psalm 103:2", text: "Bless the Lord, O my soul, and forget not all his benefits:", type: "memory-verse")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Cultivating Gratitude and Joy",
            description: "A 3-day journey to develop a heart of gratitude and experience true joy",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["gratitude", "thanksgiving", "joy"],
            days: days
        )
    }
    
    private func createStressAndOverwhelmPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.stressAndOverwhelm]
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.stressAndOverwhelm, in: prayers)
        let restStories = findStoriesByCategory("rest", in: stories) + findStoriesByCategory("peace", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Come to Me, All Who Are Weary
        days.append(PlanDay(
            dayNumber: 1,
            title: "Come to Me, All Who Are Weary",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Matthew 11:28-30", text: nil),
                    PlanScriptureReference(reference: "Psalm 62:1", text: nil)
                ],
                stories: restStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Come to me, all you who are weary and burdened, and I will give you rest. Take my yoke upon you and learn from me, for I am gentle and humble in heart.",
                verses: [
                    VerseReference(reference: "Exodus 33:14", text: "And he said, My presence shall go with thee, and I will give thee rest.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 11, description: "Read Jesus' invitation - 'Come to me, all who are weary'")
                ]
            )
        ))
        
        // Day 2: Cast Your Burdens
        days.append(PlanDay(
            dayNumber: 2,
            title: "Cast Your Burdens",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 55:22", text: nil),
                    PlanScriptureReference(reference: "1 Peter 5:7", text: nil)
                ],
                stories: restStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Cast your cares on the Lord and He will sustain you. Cast all your anxiety on Him because He cares for you.",
                verses: [
                    VerseReference(reference: "Psalm 37:5", text: "Commit thy way unto the Lord; trust also in him; and he shall bring it to pass.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Luke", chapter: 12, description: "Read Jesus' teaching on not worrying about life")
                ]
            )
        ))
        
        // Day 3: Be Still and Know
        days.append(PlanDay(
            dayNumber: 3,
            title: "Be Still and Know",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 46:10", text: nil),
                    PlanScriptureReference(reference: "Isaiah 30:15", text: nil)
                ],
                stories: restStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Be still, and know that I am God. In quietness and trust is your strength. Rest in the Lord and wait patiently for Him.",
                verses: [
                    VerseReference(reference: "Psalm 23:2", text: "He maketh me to lie down in green pastures: he leadeth me beside the still waters.", type: "memory-verse")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Finding Rest in God",
            description: "A 3-day plan to find rest and peace when life feels overwhelming",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["rest", "peace", "stress"],
            days: days
        )
    }
    
    private func createMarriagePlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeStage.marriageAndRelationships]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeStage.marriageAndRelationships, in: prayers)
        let marriageStories = findStoriesByCategory("marriage", in: stories) + findStoriesByCategory("love", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Love One Another
        days.append(PlanDay(
            dayNumber: 1,
            title: "Love One Another",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Ephesians 5:22-33", text: nil),
                    PlanScriptureReference(reference: "1 Corinthians 13:4-7", text: nil)
                ],
                stories: marriageStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Submit to one another out of reverence for Christ. Love is patient, love is kind. It does not envy, it does not boast, it is not proud.",
                verses: [
                    VerseReference(reference: "Ephesians 5:25", text: "Husbands, love your wives, even as Christ also loved the church, and gave himself for it;", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 19, description: "Read Jesus' teaching on marriage and commitment"),
                    BibleReadingReference(book: "John", chapter: 2, description: "Read about Jesus at the wedding in Cana")
                ]
            )
        ))
        
        // Day 2: Two Become One
        days.append(PlanDay(
            dayNumber: 2,
            title: "Two Become One",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Genesis 2:24", text: nil),
                    PlanScriptureReference(reference: "Mark 10:6-9", text: nil)
                ],
                stories: marriageStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "A man will leave his father and mother and be united to his wife, and they will become one flesh. What God has joined together, let no one separate.",
                verses: [
                    VerseReference(reference: "Ecclesiastes 4:9-10", text: "Two are better than one; because they have a good reward for their labour. For if they fall, the one will lift up his fellow: but woe to him that is alone when he falleth; for he hath not another to help him up.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Mark", chapter: 10, description: "Read Jesus' teaching on marriage - 'What God has joined together'")
                ]
            )
        ))
        
        // Day 3: Forgive as Christ Forgave
        days.append(PlanDay(
            dayNumber: 3,
            title: "Forgive as Christ Forgave",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Colossians 3:13", text: nil),
                    PlanScriptureReference(reference: "Ephesians 4:32", text: nil)
                ],
                stories: marriageStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Bear with each other and forgive one another if any of you has a grievance against someone. Forgive as the Lord forgave you.",
                verses: [
                    VerseReference(reference: "Proverbs 10:12", text: "Hatred stirreth up strifes: but love covereth all sins.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 18, description: "Read Jesus' teaching on forgiveness")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Strengthening Your Marriage",
            description: "A 3-day journey to build a stronger marriage through God's Word",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["marriage", "relationships", "love"],
            days: days
        )
    }
    
    private func createParentingPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeStage.parenting]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeStage.parenting, in: prayers)
        let parentingStories = findStoriesByCategory("children", in: stories) + findStoriesByCategory("family", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Train Up a Child
        days.append(PlanDay(
            dayNumber: 1,
            title: "Train Up a Child",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Proverbs 22:6", text: nil),
                    PlanScriptureReference(reference: "Deuteronomy 6:6-7", text: nil)
                ],
                stories: parentingStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Train up a child in the way he should go: and when he is old, he will not depart from it. Impress God's commands on your children.",
                verses: [
                    VerseReference(reference: "Proverbs 29:17", text: "Correct thy son, and he shall give thee rest; yea, he shall give delight unto thy soul.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Mark", chapter: 10, description: "Read about Jesus blessing the children - 'Let the little children come to me'"),
                    BibleReadingReference(book: "Matthew", chapter: 18, description: "Read Jesus' teaching on becoming like children")
                ]
            )
        ))
        
        // Day 2: Discipline with Love
        days.append(PlanDay(
            dayNumber: 2,
            title: "Discipline with Love",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Proverbs 13:24", text: nil),
                    PlanScriptureReference(reference: "Hebrews 12:6-7", text: nil)
                ],
                stories: parentingStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Whoever spares the rod hates their children, but the one who loves their children is careful to discipline them. The Lord disciplines those He loves.",
                verses: [
                    VerseReference(reference: "Ephesians 6:4", text: "And, ye fathers, provoke not your children to wrath: but bring them up in the nurture and admonition of the Lord.", type: "memory-verse")
                ]
            )
        ))
        
        // Day 3: Blessing Your Children
        days.append(PlanDay(
            dayNumber: 3,
            title: "Blessing Your Children",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 127:3-5", text: nil),
                    PlanScriptureReference(reference: "Mark 10:13-16", text: nil)
                ],
                stories: parentingStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Children are a heritage from the Lord, offspring a reward from Him. Let the little children come to me, and do not hinder them, for the kingdom of God belongs to such as these.",
                verses: [
                    VerseReference(reference: "3 John 1:4", text: "I have no greater joy than to hear that my children walk in truth.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Luke", chapter: 18, description: "Read about Jesus welcoming children - 'Let the little children come to me'")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Praying for Your Children",
            description: "A 3-day plan for parents to guide and pray for their children",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["parenting", "children", "family"],
            days: days
        )
    }
    
    private func createCareerPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeStage.careerAndWork]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeStage.careerAndWork, in: prayers)
        let workStories = findStoriesByCategory("work", in: stories) + findStoriesByCategory("purpose", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Work as Worship
        days.append(PlanDay(
            dayNumber: 1,
            title: "Work as Worship",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Colossians 3:23", text: nil),
                    PlanScriptureReference(reference: "Ecclesiastes 9:10", text: nil)
                ],
                stories: workStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Whatever you do, work at it with all your heart, as working for the Lord, not for human masters. Whatever your hand finds to do, do it with all your might.",
                verses: [
                    VerseReference(reference: "Proverbs 14:23", text: "In all labour there is profit: but the talk of the lips tendeth only to penury.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 25, description: "Read Jesus' parable of the talents - using your gifts and abilities"),
                    BibleReadingReference(book: "Luke", chapter: 12, description: "Read Jesus' teaching on not worrying about material things")
                ]
            )
        ))
        
        // Day 2: Diligence and Excellence
        days.append(PlanDay(
            dayNumber: 2,
            title: "Diligence and Excellence",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Proverbs 12:24", text: nil),
                    PlanScriptureReference(reference: "Proverbs 22:29", text: nil)
                ],
                stories: workStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Diligent hands will rule, but laziness ends in forced labor. Do you see someone skilled in their work? They will serve before kings.",
                verses: [
                    VerseReference(reference: "2 Thessalonians 3:10", text: "For even when we were with you, this we commanded you, that if any would not work, neither should he eat.", type: "memory-verse")
                ]
            )
        ))
        
        // Day 3: Finding Purpose in Work
        days.append(PlanDay(
            dayNumber: 3,
            title: "Finding Purpose in Work",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Ephesians 2:10", text: nil),
                    PlanScriptureReference(reference: "Jeremiah 29:11", text: nil)
                ],
                stories: workStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "We are God's handiwork, created in Christ Jesus to do good works, which God prepared in advance for us to do. He has plans to prosper you.",
                verses: [
                    VerseReference(reference: "1 Corinthians 10:31", text: "Whether therefore ye eat, or drink, or whatsoever ye do, do all to the glory of God.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 6, description: "Read Jesus' teaching on storing up treasures in heaven")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Work as Worship",
            description: "A 3-day journey to find purpose and meaning in your work",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["work", "career", "purpose"],
            days: days
        )
    }
    
    private func createNewBeginningsPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeTransitions.newBeginnings]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeTransitions.newBeginnings, in: prayers)
        let newBeginningsStories = findStoriesByCategory("new", in: stories) + findStoriesByCategory("beginning", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: A New Thing
        days.append(PlanDay(
            dayNumber: 1,
            title: "A New Thing",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Isaiah 43:18-19", text: nil),
                    PlanScriptureReference(reference: "2 Corinthians 5:17", text: nil)
                ],
                stories: newBeginningsStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Forget the former things; do not dwell on the past. See, I am doing a new thing! If anyone is in Christ, the new creation has come.",
                verses: [
                    VerseReference(reference: "Lamentations 3:22-23", text: "It is of the Lord's mercies that we are not consumed, because his compassions fail not. They are new every morning: great is thy faithfulness.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "John", chapter: 3, description: "Read Jesus' teaching on being born again - a new beginning"),
                    BibleReadingReference(book: "Matthew", chapter: 4, description: "Read about Jesus beginning His ministry - a new chapter")
                ]
            )
        ))
        
        // Day 2: Leaving the Past Behind
        days.append(PlanDay(
            dayNumber: 2,
            title: "Leaving the Past Behind",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Philippians 3:13-14", text: nil),
                    PlanScriptureReference(reference: "Isaiah 65:17", text: nil)
                ],
                stories: newBeginningsStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Forgetting what is behind and straining toward what is ahead, I press on toward the goal. Behold, I will create new heavens and a new earth.",
                verses: [
                    VerseReference(reference: "Ephesians 4:22-24", text: "That ye put off concerning the former conversation the old man, which is corrupt according to the deceitful lusts; And be renewed in the spirit of your mind; And that ye put on the new man, which after God is created in righteousness and true holiness.", type: "memory-verse")
                ]
            )
        ))
        
        // Day 3: Hope for the Future
        days.append(PlanDay(
            dayNumber: 3,
            title: "Hope for the Future",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Jeremiah 29:11", text: nil),
                    PlanScriptureReference(reference: "Romans 8:28", text: nil)
                ],
                stories: newBeginningsStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "I know the plans I have for you, plans to prosper you and not to harm you, plans to give you hope and a future. All things work together for good.",
                verses: [
                    VerseReference(reference: "Proverbs 16:9", text: "A man's heart deviseth his way: but the Lord directeth his steps.", type: "memory-verse")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Fresh Start Journey",
            description: "A 3-day plan for new beginnings and fresh starts with God",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["new beginnings", "fresh start", "change"],
            days: days
        )
    }
    
    private func createFacingDecisionsPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeTransitions.facingDifficultDecisions]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeTransitions.facingDifficultDecisions, in: prayers)
        let wisdomStories = findStoriesByCategory("wisdom", in: stories) + findStoriesByCategory("decision", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Trust in the Lord
        days.append(PlanDay(
            dayNumber: 1,
            title: "Trust in the Lord",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Proverbs 3:5-6", text: nil),
                    PlanScriptureReference(reference: "James 1:5", text: nil)
                ],
                stories: wisdomStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Trust in the Lord with all your heart and lean not on your own understanding; in all your ways submit to him, and he will make your paths straight. If you lack wisdom, ask God.",
                verses: [
                    VerseReference(reference: "Psalm 25:9", text: "The meek will he guide in judgment: and the meek will he teach his way.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 7, description: "Read Jesus' teaching - 'Ask, and it will be given to you'"),
                    BibleReadingReference(book: "Luke", chapter: 11, description: "Read Jesus' teaching on prayer and asking for guidance")
                ]
            )
        ))
        
        // Day 2: Seeking God's Guidance
        days.append(PlanDay(
            dayNumber: 2,
            title: "Seeking God's Guidance",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 32:8", text: nil),
                    PlanScriptureReference(reference: "Isaiah 30:21", text: nil)
                ],
                stories: wisdomStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "I will instruct you and teach you in the way you should go; I will counsel you with my loving eye on you. Your ears will hear a voice behind you, saying, 'This is the way; walk in it.'",
                verses: [
                    VerseReference(reference: "Proverbs 16:3", text: "Commit thy works unto the Lord, and thy thoughts shall be established.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "John", chapter: 14, description: "Read Jesus' words - 'I am the way, the truth, and the life'")
                ]
            )
        ))
        
        // Day 3: God's Perfect Will
        days.append(PlanDay(
            dayNumber: 3,
            title: "God's Perfect Will",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Romans 12:2", text: nil),
                    PlanScriptureReference(reference: "Ephesians 5:17", text: nil)
                ],
                stories: wisdomStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Do not conform to the pattern of this world, but be transformed by the renewing of your mind. Then you will be able to test and approve what God's will is—his good, pleasing and perfect will.",
                verses: [
                    VerseReference(reference: "1 Thessalonians 5:21", text: "Prove all things; hold fast that which is good.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 6, description: "Read Jesus' teaching on seeking first the kingdom of God")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Seeking God's Will",
            description: "A 3-day plan for making decisions with God's guidance and wisdom",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["decisions", "wisdom", "guidance"],
            days: days
        )
    }
    
    private func createTraumaPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.SpecialCircumstances.traumaAndPTSD]
        let relevantPrayers = findPrayersByCategory(PrayerType.SpecialCircumstances.traumaAndPTSD, in: prayers)
        let healingStories = findStoriesByCategory("healing", in: stories) + findStoriesByCategory("comfort", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: God is Near the Brokenhearted
        days.append(PlanDay(
            dayNumber: 1,
            title: "God is Near the Brokenhearted",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 34:18", text: nil),
                    PlanScriptureReference(reference: "Psalm 147:3", text: nil)
                ],
                stories: healingStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "The Lord is close to the brokenhearted and saves those who are crushed in spirit. He heals the brokenhearted and binds up their wounds.",
                verses: [
                    VerseReference(reference: "Isaiah 61:1", text: "The Spirit of the Lord God is upon me; because the Lord hath anointed me to preach good tidings unto the meek; he hath sent me to bind up the brokenhearted, to proclaim liberty to the captives, and the opening of the prison to them that are bound;", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 5, description: "Read the Beatitudes - 'Blessed are those who mourn'"),
                    BibleReadingReference(book: "Luke", chapter: 4, description: "Read about Jesus reading Isaiah - bringing healing to the brokenhearted")
                ]
            )
        ))
        
        // Day 2: Finding Safety in God
        days.append(PlanDay(
            dayNumber: 2,
            title: "Finding Safety in God",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 91:1-2", text: nil),
                    PlanScriptureReference(reference: "Nahum 1:7", text: nil)
                ],
                stories: healingStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Whoever dwells in the shelter of the Most High will rest in the shadow of the Almighty. The Lord is good, a refuge in times of trouble.",
                verses: [
                    VerseReference(reference: "Psalm 46:1-2", text: "God is our refuge and strength, a very present help in trouble. Therefore will not we fear, though the earth be removed, and though the mountains be carried into the midst of the sea;", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "John", chapter: 14, description: "Read Jesus' words of comfort and peace")
                ]
            )
        ))
        
        // Day 3: Restoration and Renewal
        days.append(PlanDay(
            dayNumber: 3,
            title: "Restoration and Renewal",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Joel 2:25", text: nil),
                    PlanScriptureReference(reference: "Isaiah 40:31", text: nil)
                ],
                stories: healingStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "I will restore to you the years that the swarming locust has eaten. Those who hope in the Lord will renew their strength.",
                verses: [
                    VerseReference(reference: "Jeremiah 30:17", text: "For I will restore health unto thee, and I will heal thee of thy wounds, saith the Lord; because they called thee an Outcast, saying, This is Zion, whom no man seeketh after.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Mark", chapter: 5, description: "Read about Jesus healing the demon-possessed man - restoration and healing")
                ]
            )
        ))
        
        // Day 4: Peace That Surpasses Understanding
        days.append(PlanDay(
            dayNumber: 4,
            title: "Peace That Surpasses Understanding",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Philippians 4:7", text: nil),
                    PlanScriptureReference(reference: "John 14:27", text: nil)
                ],
                stories: healingStories.dropFirst(3).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(3).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "The peace of God, which transcends all understanding, will guard your hearts and your minds. Peace I leave with you; my peace I give you.",
                verses: [
                    VerseReference(reference: "Isaiah 26:3", text: "Thou wilt keep him in perfect peace, whose mind is stayed on thee: because he trusteth in thee.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "John", chapter: 16, description: "Read Jesus' words - 'In this world you will have trouble, but take heart'"),
                    BibleReadingReference(book: "John", chapter: 14, description: "Read Jesus' promise of peace - 'My peace I give you'")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Healing Journey",
            description: "A 4-day plan for finding healing and peace after trauma",
            category: category,
            duration: 4,
            difficulty: "intermediate",
            testament: "both",
            tags: ["healing", "trauma", "peace"],
            days: days
        )
    }
    
    // MARK: - Advanced Difficulty Plans
    
    private func createAdvancedStudyPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.gratitudeAndJoy] // Using existing category
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.gratitudeAndJoy, in: prayers)
        let wisdomStories = findStoriesByCategory("wisdom", in: stories) + findStoriesByCategory("teaching", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Deep Study of Scripture
        days.append(PlanDay(
            dayNumber: 1,
            title: "Deep Study of Scripture",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "2 Timothy 2:15", text: nil),
                    PlanScriptureReference(reference: "Acts 17:11", text: nil)
                ],
                stories: wisdomStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Study to shew thyself approved unto God, a workman that needeth not to be ashamed, rightly dividing the word of truth. Now the Berean Jews were of more noble character than those in Thessalonica, for they received the message with great eagerness and examined the Scriptures every day.",
                verses: [
                    VerseReference(reference: "Joshua 1:8", text: "This book of the law shall not depart out of thy mouth; but thou shalt meditate therein day and night, that thou mayest observe to do according to all that is written therein: for then thou shalt make thy way prosperous, and then thou shalt have good success.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "2 Timothy", chapter: 2, description: "Read about studying Scripture diligently"),
                    BibleReadingReference(book: "Acts", chapter: 17, description: "Read about the Bereans who examined Scripture daily")
                ]
            )
        ))
        
        // Day 2: Theological Reflection
        days.append(PlanDay(
            dayNumber: 2,
            title: "Theological Reflection",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "1 Corinthians 2:10-13", text: nil),
                    PlanScriptureReference(reference: "Hebrews 4:12", text: nil)
                ],
                stories: wisdomStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "The Spirit searches all things, even the deep things of God. For the word of God is alive and active. Sharper than any double-edged sword, it penetrates even to dividing soul and spirit, joints and marrow.",
                verses: [
                    VerseReference(reference: "Proverbs 2:3-5", text: "Yea, if thou criest after knowledge, and liftest up thy voice for understanding; If thou seekest her as silver, and searchest for her as for hid treasures; Then shalt thou understand the fear of the Lord, and find the knowledge of God.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "1 Corinthians", chapter: 2, description: "Read about the Spirit revealing deep things"),
                    BibleReadingReference(book: "Hebrews", chapter: 4, description: "Read about the power of God's word")
                ]
            )
        ))
        
        // Day 3: Teaching and Application
        days.append(PlanDay(
            dayNumber: 3,
            title: "Teaching and Application",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "2 Timothy 3:16-17", text: nil),
                    PlanScriptureReference(reference: "James 1:22", text: nil)
                ],
                stories: wisdomStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "All Scripture is God-breathed and is useful for teaching, rebuking, correcting and training in righteousness, so that the servant of God may be thoroughly equipped for every good work. Do not merely listen to the word, and so deceive yourselves. Do what it says.",
                verses: [
                    VerseReference(reference: "Matthew 7:24", text: "Therefore whosoever heareth these sayings of mine, and doeth them, I will liken him unto a wise man, which built his house upon a rock:", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "2 Timothy", chapter: 3, description: "Read about the purpose of Scripture"),
                    BibleReadingReference(book: "James", chapter: 1, description: "Read about being doers of the word")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Advanced Bible Study",
            description: "A 3-day deep dive into Scripture study and theological reflection",
            category: category,
            duration: 3,
            difficulty: "advanced",
            testament: "both",
            tags: ["study", "theology", "teaching", "wisdom"],
            days: days
        )
    }
    
    // MARK: - Testament-Specific Plans
    
    private func createOldTestamentPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.gratitudeAndJoy] // Using existing category
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.gratitudeAndJoy, in: prayers)
        let oldTestamentStories = findStoriesByCategory("old testament", in: stories) + findStoriesByCategory("psalms", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Psalms of Praise
        days.append(PlanDay(
            dayNumber: 1,
            title: "Psalms of Praise",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 100", text: nil),
                    PlanScriptureReference(reference: "Psalm 103:1-5", text: nil)
                ],
                stories: oldTestamentStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Shout for joy to the Lord, all the earth. Praise the Lord, my soul; all my inmost being, praise his holy name. Praise the Lord, my soul, and forget not all his benefits.",
                verses: [
                    VerseReference(reference: "Psalm 150:6", text: "Let every thing that hath breath praise the Lord. Praise ye the Lord.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Psalms", chapter: 100, description: "Read Psalm 100 - A psalm for giving thanks"),
                    BibleReadingReference(book: "Psalms", chapter: 103, description: "Read Psalm 103 - Praise for the Lord's mercies")
                ]
            )
        ))
        
        // Day 2: Wisdom from Proverbs
        days.append(PlanDay(
            dayNumber: 2,
            title: "Wisdom from Proverbs",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Proverbs 3:5-6", text: nil),
                    PlanScriptureReference(reference: "Proverbs 16:3", text: nil)
                ],
                stories: oldTestamentStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Trust in the Lord with all your heart and lean not on your own understanding; in all your ways submit to him, and he will make your paths straight. Commit to the Lord whatever you do, and he will establish your plans.",
                verses: [
                    VerseReference(reference: "Proverbs 1:7", text: "The fear of the Lord is the beginning of knowledge: but fools despise wisdom and instruction.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Proverbs", chapter: 3, description: "Read about wisdom and trust in the Lord")
                ]
            )
        ))
        
        // Day 3: Prophets' Hope
        days.append(PlanDay(
            dayNumber: 3,
            title: "Prophets' Hope",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Isaiah 40:31", text: nil),
                    PlanScriptureReference(reference: "Jeremiah 29:11", text: nil)
                ],
                stories: oldTestamentStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Those who hope in the Lord will renew their strength. They will soar on wings like eagles. For I know the plans I have for you, plans to prosper you and not to harm you, plans to give you hope and a future.",
                verses: [
                    VerseReference(reference: "Isaiah 26:3", text: "Thou wilt keep him in perfect peace, whose mind is stayed on thee: because he trusteth in thee.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Isaiah", chapter: 40, description: "Read about hope and strength in the Lord")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Old Testament Journey",
            description: "A 3-day exploration of Psalms, Proverbs, and Prophets from the Old Testament",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "old",
            tags: ["old testament", "psalms", "wisdom", "prophets"],
            days: days
        )
    }
    
    private func createNewTestamentPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.gratitudeAndJoy] // Using existing category
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.gratitudeAndJoy, in: prayers)
        let newTestamentStories = findStoriesByCategory("new testament", in: stories) + findStoriesByCategory("gospel", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Gospel Truth
        days.append(PlanDay(
            dayNumber: 1,
            title: "Gospel Truth",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "John 3:16", text: nil),
                    PlanScriptureReference(reference: "Romans 5:8", text: nil)
                ],
                stories: newTestamentStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "For God so loved the world that he gave his one and only Son, that whoever believes in him shall not perish but have eternal life. But God demonstrates his own love for us in this: While we were still sinners, Christ died for us.",
                verses: [
                    VerseReference(reference: "John 14:6", text: "Jesus saith unto him, I am the way, the truth, and the life: no man cometh unto the Father, but by me.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "John", chapter: 3, description: "Read about God's love and salvation"),
                    BibleReadingReference(book: "Romans", chapter: 5, description: "Read about God's love demonstrated")
                ]
            )
        ))
        
        // Day 2: Living in Christ
        days.append(PlanDay(
            dayNumber: 2,
            title: "Living in Christ",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Galatians 2:20", text: nil),
                    PlanScriptureReference(reference: "Colossians 3:1-2", text: nil)
                ],
                stories: newTestamentStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "I have been crucified with Christ and I no longer live, but Christ lives in me. Set your hearts on things above, where Christ is, seated at the right hand of God. Set your minds on things above, not on earthly things.",
                verses: [
                    VerseReference(reference: "2 Corinthians 5:17", text: "Therefore if any man be in Christ, he is a new creature: old things are passed away; behold, all things are become new.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Galatians", chapter: 2, description: "Read about living in Christ")
                ]
            )
        ))
        
        // Day 3: Love and Service
        days.append(PlanDay(
            dayNumber: 3,
            title: "Love and Service",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "John 13:34-35", text: nil),
                    PlanScriptureReference(reference: "1 John 4:19", text: nil)
                ],
                stories: newTestamentStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "A new command I give you: Love one another. As I have loved you, so you must love one another. By this everyone will know that you are my disciples. We love because he first loved us.",
                verses: [
                    VerseReference(reference: "1 Corinthians 13:13", text: "And now abideth faith, hope, charity, these three; but the greatest of these is charity.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "John", chapter: 13, description: "Read about the new command to love"),
                    BibleReadingReference(book: "1 John", chapter: 4, description: "Read about God's love")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "New Testament Journey",
            description: "A 3-day exploration of the Gospels, Epistles, and teachings of Jesus",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "new",
            tags: ["new testament", "gospel", "jesus", "love"],
            days: days
        )
    }
    
    // MARK: - Additional Emotional Category Plans
    
    private func createDepressionAndDiscouragementPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.depressionAndDiscouragement]
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.depressionAndDiscouragement, in: prayers)
        let hopeStories = findStoriesByCategory("hope", in: stories) + findStoriesByCategory("encouragement", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Light in Darkness
        days.append(PlanDay(
            dayNumber: 1,
            title: "Light in Darkness",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 34:18", text: nil),
                    PlanScriptureReference(reference: "Isaiah 41:10", text: nil)
                ],
                stories: hopeStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "The Lord is close to the brokenhearted and saves those who are crushed in spirit. Do not fear, for I am with you.",
                verses: [
                    VerseReference(reference: "Psalm 42:11", text: "Why art thou cast down, O my soul? and why art thou disquieted within me? hope thou in God: for I shall yet praise him, who is the health of my countenance, and my God.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Psalms", chapter: 42, description: "Read Psalm 42 - 'Why are you downcast, O my soul?'"),
                    BibleReadingReference(book: "Psalms", chapter: 34, description: "Read Psalm 34 - 'The Lord is close to the brokenhearted'")
                ]
            )
        ))
        
        // Day 2: Hope in Despair
        days.append(PlanDay(
            dayNumber: 2,
            title: "Hope in Despair",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Lamentations 3:22-23", text: nil),
                    PlanScriptureReference(reference: "Romans 8:28", text: nil)
                ],
                stories: hopeStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Because of the Lord's great love we are not consumed, for his compassions never fail. They are new every morning. And we know that in all things God works for the good of those who love him.",
                verses: [
                    VerseReference(reference: "Jeremiah 29:11", text: "For I know the thoughts that I think toward you, saith the Lord, thoughts of peace, and not of evil, to give you an expected end.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Lamentations", chapter: 3, description: "Read Lamentations 3:19-33 - Hope in the midst of suffering")
                ]
            )
        ))
        
        // Day 3: Strength for Today
        days.append(PlanDay(
            dayNumber: 3,
            title: "Strength for Today",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "2 Corinthians 4:16-18", text: nil),
                    PlanScriptureReference(reference: "Philippians 4:13", text: nil)
                ],
                stories: hopeStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "We do not lose heart. Though outwardly we are wasting away, yet inwardly we are being renewed day by day. I can do all things through Christ who strengthens me.",
                verses: [
                    VerseReference(reference: "Isaiah 40:31", text: "But they that wait upon the Lord shall renew their strength; they shall mount up with wings as eagles; they shall run, and not be weary; and they shall walk, and not faint.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "2 Corinthians", chapter: 4, description: "Read about not losing heart in difficult times")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Finding Light in Darkness",
            description: "A 3-day journey to find hope and strength during times of depression and discouragement",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["depression", "hope", "encouragement"],
            days: days
        )
    }
    
    private func createLonelinessPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.loneliness]
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.loneliness, in: prayers)
        let companionshipStories = findStoriesByCategory("companionship", in: stories) + findStoriesByCategory("friendship", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Never Alone
        days.append(PlanDay(
            dayNumber: 1,
            title: "Never Alone",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Deuteronomy 31:6", text: nil),
                    PlanScriptureReference(reference: "Hebrews 13:5", text: nil)
                ],
                stories: companionshipStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Be strong and courageous. Do not be afraid or terrified, for the Lord your God goes with you; he will never leave you nor forsake you.",
                verses: [
                    VerseReference(reference: "Joshua 1:9", text: "Have not I commanded thee? Be strong and of a good courage; be not afraid, neither be thou dismayed: for the Lord thy God is with thee whithersoever thou goest.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Deuteronomy", chapter: 31, description: "Read God's promise to never leave or forsake you")
                ]
            )
        ))
        
        // Day 2: God's Presence
        days.append(PlanDay(
            dayNumber: 2,
            title: "God's Presence",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 23:4", text: nil),
                    PlanScriptureReference(reference: "Matthew 28:20", text: nil)
                ],
                stories: companionshipStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Even though I walk through the darkest valley, I will fear no evil, for you are with me. And surely I am with you always, to the very end of the age.",
                verses: [
                    VerseReference(reference: "Psalm 139:7-10", text: "Whither shall I go from thy spirit? or whither shall I flee from thy presence? If I ascend up into heaven, thou art there: if I make my bed in hell, behold, thou art there.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Psalms", chapter: 23, description: "Read Psalm 23 - The Lord is my shepherd")
                ]
            )
        ))
        
        // Day 3: Finding Community
        days.append(PlanDay(
            dayNumber: 3,
            title: "Finding Community",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Ecclesiastes 4:9-10", text: nil),
                    PlanScriptureReference(reference: "Hebrews 10:24-25", text: nil)
                ],
                stories: companionshipStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Two are better than one. Let us consider how we may spur one another on toward love and good deeds, not giving up meeting together.",
                verses: [
                    VerseReference(reference: "Proverbs 18:24", text: "A man that hath friends must shew himself friendly: and there is a friend that sticketh closer than a brother.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Acts", chapter: 2, description: "Read about the early church community")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Never Alone",
            description: "A 3-day plan to find comfort in God's presence and discover true companionship",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["loneliness", "companionship", "presence"],
            days: days
        )
    }
    
    private func createAngerAndResentmentPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.angerAndResentment]
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.angerAndResentment, in: prayers)
        let forgivenessStories = findStoriesByCategory("forgiveness", in: stories) + findStoriesByCategory("peace", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Slow to Anger
        days.append(PlanDay(
            dayNumber: 1,
            title: "Slow to Anger",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "James 1:19-20", text: nil),
                    PlanScriptureReference(reference: "Proverbs 15:1", text: nil)
                ],
                stories: forgivenessStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Everyone should be quick to listen, slow to speak and slow to become angry, because human anger does not produce the righteousness that God desires.",
                verses: [
                    VerseReference(reference: "Ephesians 4:26", text: "Be ye angry, and sin not: let not the sun go down upon your wrath:", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "James", chapter: 1, description: "Read about being slow to anger")
                ]
            )
        ))
        
        // Day 2: Let Go of Resentment
        days.append(PlanDay(
            dayNumber: 2,
            title: "Let Go of Resentment",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Ephesians 4:31-32", text: nil),
                    PlanScriptureReference(reference: "Colossians 3:8", text: nil)
                ],
                stories: forgivenessStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Get rid of all bitterness, rage and anger. Be kind and compassionate to one another, forgiving each other, just as in Christ God forgave you.",
                verses: [
                    VerseReference(reference: "Proverbs 19:11", text: "The discretion of a man deferreth his anger; and it is his glory to pass over a transgression.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Ephesians", chapter: 4, description: "Read about putting away anger and bitterness")
                ]
            )
        ))
        
        // Day 3: Peace Over Anger
        days.append(PlanDay(
            dayNumber: 3,
            title: "Peace Over Anger",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Proverbs 16:32", text: nil),
                    PlanScriptureReference(reference: "Galatians 5:22-23", text: nil)
                ],
                stories: forgivenessStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Better a patient person than a warrior, one with self-control than one who takes a city. The fruit of the Spirit is love, joy, peace, forbearance, kindness, goodness, faithfulness, gentleness and self-control.",
                verses: [
                    VerseReference(reference: "Proverbs 14:29", text: "He that is slow to wrath is of great understanding: but he that is hasty of spirit exalteth folly.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Galatians", chapter: 5, description: "Read about the fruit of the Spirit including self-control")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Peace Over Anger",
            description: "A 3-day journey to overcome anger and resentment with God's peace",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["anger", "forgiveness", "peace"],
            days: days
        )
    }
    
    private func createGuiltAndShamePlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.Emotional.guiltAndShame]
        let relevantPrayers = findPrayersByCategory(PrayerType.Emotional.guiltAndShame, in: prayers)
        let forgivenessStories = findStoriesByCategory("forgiveness", in: stories) + findStoriesByCategory("grace", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Freedom from Guilt
        days.append(PlanDay(
            dayNumber: 1,
            title: "Freedom from Guilt",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Romans 8:1", text: nil),
                    PlanScriptureReference(reference: "1 John 1:9", text: nil)
                ],
                stories: forgivenessStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Therefore, there is now no condemnation for those who are in Christ Jesus. If we confess our sins, he is faithful and just and will forgive us our sins.",
                verses: [
                    VerseReference(reference: "Psalm 103:12", text: "As far as the east is from the west, so far hath he removed our transgressions from us.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Romans", chapter: 8, description: "Read about no condemnation in Christ")
                ]
            )
        ))
        
        // Day 2: Covered by Grace
        days.append(PlanDay(
            dayNumber: 2,
            title: "Covered by Grace",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Ephesians 2:8-9", text: nil),
                    PlanScriptureReference(reference: "Isaiah 1:18", text: nil)
                ],
                stories: forgivenessStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "For it is by grace you have been saved, through faith—and this is not from yourselves, it is the gift of God. Though your sins are like scarlet, they shall be as white as snow.",
                verses: [
                    VerseReference(reference: "Micah 7:19", text: "He will turn again, he will have compassion upon us; he will subdue our iniquities; and thou wilt cast all their sins into the depths of the sea.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Ephesians", chapter: 2, description: "Read about salvation by grace")
                ]
            )
        ))
        
        // Day 3: New Identity in Christ
        days.append(PlanDay(
            dayNumber: 3,
            title: "New Identity in Christ",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "2 Corinthians 5:17", text: nil),
                    PlanScriptureReference(reference: "Romans 5:8", text: nil)
                ],
                stories: forgivenessStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Therefore, if anyone is in Christ, the new creation has come: The old has gone, the new is here! But God demonstrates his own love for us in this: While we were still sinners, Christ died for us.",
                verses: [
                    VerseReference(reference: "1 Peter 2:9", text: "But ye are a chosen generation, a royal priesthood, an holy nation, a peculiar people; that ye should shew forth the praises of him who hath called you out of darkness into his marvellous light:", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "2 Corinthians", chapter: 5, description: "Read about being a new creation in Christ")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Freedom from Guilt and Shame",
            description: "A 3-day journey to find freedom and new identity in Christ's forgiveness",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["guilt", "shame", "forgiveness", "grace"],
            days: days
        )
    }
    
    // MARK: - Additional Life Stage Plans
    
    private func createPregnancyAndNewBabyPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeStage.pregnancyAndNewBaby]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeStage.pregnancyAndNewBaby, in: prayers)
        let blessingStories = findStoriesByCategory("blessing", in: stories) + findStoriesByCategory("children", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Expectant Hope
        days.append(PlanDay(
            dayNumber: 1,
            title: "Expectant Hope",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 127:3", text: nil),
                    PlanScriptureReference(reference: "Jeremiah 29:11", text: nil)
                ],
                stories: blessingStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Children are a heritage from the Lord, offspring a reward from him. For I know the plans I have for you, plans to prosper you and not to harm you, plans to give you hope and a future.",
                verses: [
                    VerseReference(reference: "Psalm 139:13-14", text: "For thou hast possessed my reins: thou hast covered me in my mother's womb. I will praise thee; for I am fearfully and wonderfully made: marvellous are thy works; and that my soul knoweth right well.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Psalms", chapter: 127, description: "Read about children as a blessing from the Lord")
                ]
            )
        ))
        
        // Day 2: Trusting God's Timing
        days.append(PlanDay(
            dayNumber: 2,
            title: "Trusting God's Timing",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Ecclesiastes 3:1", text: nil),
                    PlanScriptureReference(reference: "Isaiah 40:31", text: nil)
                ],
                stories: blessingStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "There is a time for everything, and a season for every activity under the heavens. Those who hope in the Lord will renew their strength.",
                verses: [
                    VerseReference(reference: "Proverbs 3:5-6", text: "Trust in the Lord with all thine heart; and lean not unto thine own understanding. In all thy ways acknowledge him, and he shall direct thy paths.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Ecclesiastes", chapter: 3, description: "Read about God's perfect timing")
                ]
            )
        ))
        
        // Day 3: Prayers for Baby
        days.append(PlanDay(
            dayNumber: 3,
            title: "Prayers for Baby",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "1 Samuel 1:27-28", text: nil),
                    PlanScriptureReference(reference: "Luke 2:40", text: nil)
                ],
                stories: blessingStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "I prayed for this child, and the Lord has granted me what I asked of him. And the child grew and became strong; he was filled with wisdom, and the grace of God was on him.",
                verses: [
                    VerseReference(reference: "3 John 1:4", text: "I have no greater joy than to hear that my children walk in truth.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "1 Samuel", chapter: 1, description: "Read about Hannah's prayer for a child")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Expectant Hope",
            description: "A 3-day plan for pregnancy and new baby, filled with prayers and blessings",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["pregnancy", "baby", "blessing", "hope"],
            days: days
        )
    }
    
    private func createStudentLifePlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeStage.studentLife]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeStage.studentLife, in: prayers)
        let wisdomStories = findStoriesByCategory("wisdom", in: stories) + findStoriesByCategory("learning", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Wisdom for Studies
        days.append(PlanDay(
            dayNumber: 1,
            title: "Wisdom for Studies",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Proverbs 2:6", text: nil),
                    PlanScriptureReference(reference: "James 1:5", text: nil)
                ],
                stories: wisdomStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "For the Lord gives wisdom; from his mouth come knowledge and understanding. If any of you lacks wisdom, you should ask God, who gives generously to all without finding fault.",
                verses: [
                    VerseReference(reference: "Proverbs 4:7", text: "Wisdom is the principal thing; therefore get wisdom: and with all thy getting get understanding.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Proverbs", chapter: 2, description: "Read about seeking wisdom")
                ]
            )
        ))
        
        // Day 2: Academic Excellence
        days.append(PlanDay(
            dayNumber: 2,
            title: "Academic Excellence",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Colossians 3:23", text: nil),
                    PlanScriptureReference(reference: "Ecclesiastes 9:10", text: nil)
                ],
                stories: wisdomStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Whatever you do, work at it with all your heart, as working for the Lord. Whatever your hand finds to do, do it with all your might.",
                verses: [
                    VerseReference(reference: "Proverbs 22:29", text: "Seest thou a man diligent in his business? he shall stand before kings; he shall not stand before mean men.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Colossians", chapter: 3, description: "Read about working as unto the Lord")
                ]
            )
        ))
        
        // Day 3: Faith on Campus
        days.append(PlanDay(
            dayNumber: 3,
            title: "Faith on Campus",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "1 Timothy 4:12", text: nil),
                    PlanScriptureReference(reference: "Daniel 1:17", text: nil)
                ],
                stories: wisdomStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Don't let anyone look down on you because you are young, but set an example for the believers. To these four young men God gave knowledge and understanding of all kinds of literature and learning.",
                verses: [
                    VerseReference(reference: "Matthew 5:16", text: "Let your light so shine before men, that they may see your good works, and glorify your Father which is in heaven.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Daniel", chapter: 1, description: "Read about Daniel's excellence in learning")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Wisdom for Students",
            description: "A 3-day plan for academic excellence and faith in student life",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["student", "wisdom", "academic", "learning"],
            days: days
        )
    }
    
    private func createRetirementAndAgingPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeStage.retirementAndAging]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeStage.retirementAndAging, in: prayers)
        let wisdomStories = findStoriesByCategory("wisdom", in: stories) + findStoriesByCategory("legacy", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: A New Season
        days.append(PlanDay(
            dayNumber: 1,
            title: "A New Season",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Ecclesiastes 3:1", text: nil),
                    PlanScriptureReference(reference: "Psalm 92:14", text: nil)
                ],
                stories: wisdomStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "There is a time for everything, and a season for every activity under the heavens. They will still bear fruit in old age, they will stay fresh and green.",
                verses: [
                    VerseReference(reference: "Proverbs 16:31", text: "The hoary head is a crown of glory, if it be found in the way of righteousness.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Psalms", chapter: 92, description: "Read about bearing fruit in old age")
                ]
            )
        ))
        
        // Day 2: Legacy of Faith
        days.append(PlanDay(
            dayNumber: 2,
            title: "Legacy of Faith",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 71:18", text: nil),
                    PlanScriptureReference(reference: "Deuteronomy 6:7", text: nil)
                ],
                stories: wisdomStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Even when I am old and gray, do not forsake me, my God, till I declare your power to the next generation. Impress them on your children.",
                verses: [
                    VerseReference(reference: "2 Timothy 2:2", text: "And the things that thou hast heard of me among many witnesses, the same commit thou to faithful men, who shall be able to teach others also.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Psalms", chapter: 71, description: "Read about declaring God's power to the next generation")
                ]
            )
        ))
        
        // Day 3: Wisdom and Purpose
        days.append(PlanDay(
            dayNumber: 3,
            title: "Wisdom and Purpose",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Titus 2:2-3", text: nil),
                    PlanScriptureReference(reference: "Proverbs 20:29", text: nil)
                ],
                stories: wisdomStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Teach the older men to be temperate, worthy of respect, self-controlled, and sound in faith. The glory of young men is their strength, gray hair the splendor of the old.",
                verses: [
                    VerseReference(reference: "Job 12:12", text: "With the ancient is wisdom; and in length of days understanding.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Titus", chapter: 2, description: "Read about the role of older believers")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "A New Season",
            description: "A 3-day plan for retirement and aging with purpose and legacy",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["retirement", "aging", "legacy", "wisdom"],
            days: days
        )
    }
    
    private func createIllnessAndHealthStrugglesPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeStage.illnessAndHealthStruggles]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeStage.illnessAndHealthStruggles, in: prayers)
        let healingStories = findStoriesByCategory("healing", in: stories) + findStoriesByCategory("comfort", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: God is Our Healer
        days.append(PlanDay(
            dayNumber: 1,
            title: "God is Our Healer",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Exodus 15:26", text: nil),
                    PlanScriptureReference(reference: "Psalm 103:3", text: nil)
                ],
                stories: healingStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "I am the Lord, who heals you. Praise the Lord, my soul, and forget not all his benefits—who forgives all your sins and heals all your diseases.",
                verses: [
                    VerseReference(reference: "Jeremiah 30:17", text: "For I will restore health unto thee, and I will heal thee of thy wounds, saith the Lord; because they called thee an Outcast, saying, This is Zion, whom no man seeketh after.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "James", chapter: 5, description: "Read about prayer for the sick")
                ]
            )
        ))
        
        // Day 2: Strength in Weakness
        days.append(PlanDay(
            dayNumber: 2,
            title: "Strength in Weakness",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "2 Corinthians 12:9", text: nil),
                    PlanScriptureReference(reference: "Isaiah 40:29", text: nil)
                ],
                stories: healingStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "My grace is sufficient for you, for my power is made perfect in weakness. He gives strength to the weary and increases the power of the weak.",
                verses: [
                    VerseReference(reference: "Philippians 4:13", text: "I can do all things through Christ which strengtheneth me.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "2 Corinthians", chapter: 12, description: "Read about God's strength in weakness")
                ]
            )
        ))
        
        // Day 3: Hope and Comfort
        days.append(PlanDay(
            dayNumber: 3,
            title: "Hope and Comfort",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 41:3", text: nil),
                    PlanScriptureReference(reference: "Revelation 21:4", text: nil)
                ],
                stories: healingStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "The Lord sustains them on their sickbed and restores them from their bed of illness. He will wipe every tear from their eyes. There will be no more death or mourning or crying or pain.",
                verses: [
                    VerseReference(reference: "Psalm 30:2", text: "O Lord my God, I cried unto thee, and thou hast healed me.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Revelation", chapter: 21, description: "Read about the promise of no more pain")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Healing and Hope",
            description: "A 3-day plan for illness and health struggles with God's healing and comfort",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["illness", "healing", "health", "comfort"],
            days: days
        )
    }
    
    private func createFinancialStrugglePlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeStage.financialStruggle]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeStage.financialStruggle, in: prayers)
        let provisionStories = findStoriesByCategory("provision", in: stories) + findStoriesByCategory("trust", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Trusting God's Provision
        days.append(PlanDay(
            dayNumber: 1,
            title: "Trusting God's Provision",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Matthew 6:25-26", text: nil),
                    PlanScriptureReference(reference: "Philippians 4:19", text: nil)
                ],
                stories: provisionStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Do not worry about your life, what you will eat or drink. Look at the birds of the air; they do not sow or reap, yet your heavenly Father feeds them. And my God will meet all your needs.",
                verses: [
                    VerseReference(reference: "Psalm 37:25", text: "I have been young, and now am old; yet have I not seen the righteous forsaken, nor his seed begging bread.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 6, description: "Read about not worrying about material needs")
                ]
            )
        ))
        
        // Day 2: Contentment in All Circumstances
        days.append(PlanDay(
            dayNumber: 2,
            title: "Contentment in All Circumstances",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Philippians 4:11-12", text: nil),
                    PlanScriptureReference(reference: "1 Timothy 6:6", text: nil)
                ],
                stories: provisionStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "I have learned to be content whatever the circumstances. I know what it is to be in need, and I know what it is to have plenty. But godliness with contentment is great gain.",
                verses: [
                    VerseReference(reference: "Hebrews 13:5", text: "Let your conversation be without covetousness; and be content with such things as ye have: for he hath said, I will never leave thee, nor forsake thee.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Philippians", chapter: 4, description: "Read about learning contentment")
                ]
            )
        ))
        
        // Day 3: Stewardship and Trust
        days.append(PlanDay(
            dayNumber: 3,
            title: "Stewardship and Trust",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Malachi 3:10", text: nil),
                    PlanScriptureReference(reference: "Proverbs 3:9-10", text: nil)
                ],
                stories: provisionStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Bring the whole tithe into the storehouse. Honor the Lord with your wealth, with the firstfruits of all your crops; then your barns will be filled to overflowing.",
                verses: [
                    VerseReference(reference: "Luke 6:38", text: "Give, and it shall be given unto you; good measure, pressed down, and shaken together, and running over, shall men give into your bosom. For with the same measure that ye mete withal it shall be measured to you again.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Malachi", chapter: 3, description: "Read about bringing tithes and offerings")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Trusting God's Provision",
            description: "A 3-day plan for financial struggles with trust and stewardship",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["financial", "provision", "trust", "stewardship"],
            days: days
        )
    }
    
    // MARK: - Additional Life Transitions Plans
    
    private func createMovingRelocationPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeTransitions.movingRelocation]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeTransitions.movingRelocation, in: prayers)
        let journeyStories = findStoriesByCategory("journey", in: stories) + findStoriesByCategory("trust", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Trusting God's Guidance
        days.append(PlanDay(
            dayNumber: 1,
            title: "Trusting God's Guidance",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Proverbs 3:5-6", text: nil),
                    PlanScriptureReference(reference: "Psalm 32:8", text: nil)
                ],
                stories: journeyStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Trust in the Lord with all your heart and lean not on your own understanding; in all your ways submit to him, and he will make your paths straight. I will instruct you and teach you in the way you should go.",
                verses: [
                    VerseReference(reference: "Isaiah 30:21", text: "And thine ears shall hear a word behind thee, saying, This is the way, walk ye in it, when ye turn to the right hand, and when ye turn to the left.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Proverbs", chapter: 3, description: "Read about trusting God's guidance")
                ]
            )
        ))
        
        // Day 2: God Goes Before You
        days.append(PlanDay(
            dayNumber: 2,
            title: "God Goes Before You",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Deuteronomy 31:8", text: nil),
                    PlanScriptureReference(reference: "Joshua 1:9", text: nil)
                ],
                stories: journeyStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "The Lord himself goes before you and will be with you; he will never leave you nor forsake you. Do not be afraid; do not be discouraged. Be strong and courageous.",
                verses: [
                    VerseReference(reference: "Exodus 23:20", text: "Behold, I send an Angel before thee, to keep thee in the way, and to bring thee into the place which I have prepared.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Deuteronomy", chapter: 31, description: "Read about God going before you")
                ]
            )
        ))
        
        // Day 3: New Place, Same God
        days.append(PlanDay(
            dayNumber: 3,
            title: "New Place, Same God",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Hebrews 13:8", text: nil),
                    PlanScriptureReference(reference: "Psalm 46:1", text: nil)
                ],
                stories: journeyStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Jesus Christ is the same yesterday and today and forever. God is our refuge and strength, an ever-present help in trouble.",
                verses: [
                    VerseReference(reference: "Malachi 3:6", text: "For I am the Lord, I change not; therefore ye sons of Jacob are not consumed.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Hebrews", chapter: 13, description: "Read about God's unchanging nature")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Moving Forward",
            description: "A 3-day plan for moving and relocation with God's guidance",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["moving", "relocation", "guidance", "trust"],
            days: days
        )
    }
    
    private func createAddictionAndRecoveryPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeTransitions.addictionAndRecovery]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeTransitions.addictionAndRecovery, in: prayers)
        let freedomStories = findStoriesByCategory("freedom", in: stories) + findStoriesByCategory("redemption", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Freedom in Christ
        days.append(PlanDay(
            dayNumber: 1,
            title: "Freedom in Christ",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "John 8:36", text: nil),
                    PlanScriptureReference(reference: "2 Corinthians 5:17", text: nil)
                ],
                stories: freedomStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "So if the Son sets you free, you will be free indeed. Therefore, if anyone is in Christ, the new creation has come: The old has gone, the new is here!",
                verses: [
                    VerseReference(reference: "Galatians 5:1", text: "Stand fast therefore in the liberty wherewith Christ hath made us free, and be not entangled again with the yoke of bondage.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "John", chapter: 8, description: "Read about freedom in Christ")
                ]
            )
        ))
        
        // Day 2: Strength to Overcome
        days.append(PlanDay(
            dayNumber: 2,
            title: "Strength to Overcome",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "1 Corinthians 10:13", text: nil),
                    PlanScriptureReference(reference: "Philippians 4:13", text: nil)
                ],
                stories: freedomStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "No temptation has overtaken you except what is common to mankind. And God is faithful; he will not let you be tempted beyond what you can bear. I can do all this through him who gives me strength.",
                verses: [
                    VerseReference(reference: "James 4:7", text: "Submit yourselves therefore to God. Resist the devil, and he will flee from you.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "1 Corinthians", chapter: 10, description: "Read about God's faithfulness in temptation")
                ]
            )
        ))
        
        // Day 3: New Life, New Purpose
        days.append(PlanDay(
            dayNumber: 3,
            title: "New Life, New Purpose",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Romans 6:4", text: nil),
                    PlanScriptureReference(reference: "Ephesians 2:10", text: nil)
                ],
                stories: freedomStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "We were therefore buried with him through baptism into death in order that, just as Christ was raised from the dead, we too may live a new life. For we are God's handiwork, created in Christ Jesus to do good works.",
                verses: [
                    VerseReference(reference: "Romans 12:2", text: "And be not conformed to this world: but be ye transformed by the renewing of your mind, that ye may prove what is that good, and acceptable, and perfect, will of God.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Romans", chapter: 6, description: "Read about new life in Christ")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Path to Freedom",
            description: "A 3-day plan for addiction and recovery with God's strength",
            category: category,
            duration: 3,
            difficulty: "intermediate",
            testament: "both",
            tags: ["addiction", "recovery", "freedom", "strength"],
            days: days
        )
    }
    
    private func createForgivenessPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeTransitions.forgivenessSeekingOrGiving]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeTransitions.forgivenessSeekingOrGiving, in: prayers)
        let forgivenessStories = findStoriesByCategory("forgiveness", in: stories) + findStoriesByCategory("mercy", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: God's Forgiveness
        days.append(PlanDay(
            dayNumber: 1,
            title: "God's Forgiveness",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "1 John 1:9", text: nil),
                    PlanScriptureReference(reference: "Ephesians 1:7", text: nil)
                ],
                stories: forgivenessStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "If we confess our sins, he is faithful and just and will forgive us our sins. In him we have redemption through his blood, the forgiveness of sins.",
                verses: [
                    VerseReference(reference: "Psalm 103:12", text: "As far as the east is from the west, so far hath he removed our transgressions from us.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "1 John", chapter: 1, description: "Read about God's forgiveness")
                ]
            )
        ))
        
        // Day 2: Forgiving Others
        days.append(PlanDay(
            dayNumber: 2,
            title: "Forgiving Others",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Matthew 6:14-15", text: nil),
                    PlanScriptureReference(reference: "Colossians 3:13", text: nil)
                ],
                stories: forgivenessStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "For if you forgive other people when they sin against you, your heavenly Father will also forgive you. Bear with each other and forgive one another if any of you has a grievance against someone.",
                verses: [
                    VerseReference(reference: "Ephesians 4:32", text: "And be ye kind one to another, tenderhearted, forgiving one another, even as God for Christ's sake hath forgiven you.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 18, description: "Read the parable of the unforgiving servant")
                ]
            )
        ))
        
        // Day 3: Freedom Through Forgiveness
        days.append(PlanDay(
            dayNumber: 3,
            title: "Freedom Through Forgiveness",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Luke 6:37", text: nil),
                    PlanScriptureReference(reference: "Mark 11:25", text: nil)
                ],
                stories: forgivenessStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Forgive, and you will be forgiven. And when you stand praying, if you hold anything against anyone, forgive them, so that your Father in heaven may forgive you your sins.",
                verses: [
                    VerseReference(reference: "Proverbs 17:9", text: "He that covereth a transgression seeketh love; but he that repeateth a matter separateth very friends.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Luke", chapter: 7, description: "Read about the woman who was forgiven much")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "The Power of Forgiveness",
            description: "A 3-day journey to experience and extend forgiveness",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["forgiveness", "mercy", "freedom", "healing"],
            days: days
        )
    }
    
    private func createPurposeAndCallingPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.LifeTransitions.purposeAndCalling]
        let relevantPrayers = findPrayersByCategory(PrayerType.LifeTransitions.purposeAndCalling, in: prayers)
        let purposeStories = findStoriesByCategory("purpose", in: stories) + findStoriesByCategory("calling", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Created for Purpose
        days.append(PlanDay(
            dayNumber: 1,
            title: "Created for Purpose",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Ephesians 2:10", text: nil),
                    PlanScriptureReference(reference: "Jeremiah 29:11", text: nil)
                ],
                stories: purposeStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "For we are God's handiwork, created in Christ Jesus to do good works, which God prepared in advance for us to do. For I know the plans I have for you, plans to prosper you and not to harm you, plans to give you hope and a future.",
                verses: [
                    VerseReference(reference: "Proverbs 19:21", text: "There are many devices in a man's heart; nevertheless the counsel of the Lord, that shall stand.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Ephesians", chapter: 2, description: "Read about being created for good works")
                ]
            )
        ))
        
        // Day 2: Discovering Your Calling
        days.append(PlanDay(
            dayNumber: 2,
            title: "Discovering Your Calling",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Romans 8:28", text: nil),
                    PlanScriptureReference(reference: "1 Corinthians 7:17", text: nil)
                ],
                stories: purposeStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "And we know that in all things God works for the good of those who love him, who have been called according to his purpose. Nevertheless, each person should live as a believer in whatever situation the Lord has assigned to them.",
                verses: [
                    VerseReference(reference: "1 Peter 2:9", text: "But ye are a chosen generation, a royal priesthood, an holy nation, a peculiar people; that ye should shew forth the praises of him who hath called you out of darkness into his marvellous light:", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Romans", chapter: 8, description: "Read about God's purpose for your life")
                ]
            )
        ))
        
        // Day 3: Living Out Your Purpose
        days.append(PlanDay(
            dayNumber: 3,
            title: "Living Out Your Purpose",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Colossians 3:23-24", text: nil),
                    PlanScriptureReference(reference: "Matthew 5:16", text: nil)
                ],
                stories: purposeStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Whatever you do, work at it with all your heart, as working for the Lord. Let your light shine before others, that they may see your good deeds and glorify your Father in heaven.",
                verses: [
                    VerseReference(reference: "Micah 6:8", text: "He hath shewed thee, O man, what is good; and what doth the Lord require of thee, but to do justly, and to love mercy, and to walk humbly with thy God?", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Colossians", chapter: 3, description: "Read about working as unto the Lord")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Discovering Your Purpose",
            description: "A 3-day journey to discover and live out God's calling for your life",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["purpose", "calling", "vocation", "meaning"],
            days: days
        )
    }
    
    // MARK: - Additional Special Circumstances Plans
    
    private func createDivorceAndSeparationPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.SpecialCircumstances.divorceAndSeparation]
        let relevantPrayers = findPrayersByCategory(PrayerType.SpecialCircumstances.divorceAndSeparation, in: prayers)
        let healingStories = findStoriesByCategory("healing", in: stories) + findStoriesByCategory("comfort", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: God's Comfort in Loss
        days.append(PlanDay(
            dayNumber: 1,
            title: "God's Comfort in Loss",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Psalm 34:18", text: nil),
                    PlanScriptureReference(reference: "2 Corinthians 1:3-4", text: nil)
                ],
                stories: healingStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "The Lord is close to the brokenhearted and saves those who are crushed in spirit. Praise be to the God and Father of our Lord Jesus Christ, the Father of compassion and the God of all comfort.",
                verses: [
                    VerseReference(reference: "Psalm 147:3", text: "He healeth the broken in heart, and bindeth up their wounds.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Psalms", chapter: 34, description: "Read about God's comfort for the brokenhearted")
                ]
            )
        ))
        
        // Day 2: New Beginnings
        days.append(PlanDay(
            dayNumber: 2,
            title: "New Beginnings",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Isaiah 43:18-19", text: nil),
                    PlanScriptureReference(reference: "2 Corinthians 5:17", text: nil)
                ],
                stories: healingStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Forget the former things; do not dwell on the past. See, I am doing a new thing! Therefore, if anyone is in Christ, the new creation has come: The old has gone, the new is here!",
                verses: [
                    VerseReference(reference: "Lamentations 3:22-23", text: "It is of the Lord's mercies that we are not consumed, because his compassions fail not. They are new every morning: great is thy faithfulness.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Isaiah", chapter: 43, description: "Read about God doing a new thing")
                ]
            )
        ))
        
        // Day 3: Hope for the Future
        days.append(PlanDay(
            dayNumber: 3,
            title: "Hope for the Future",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Jeremiah 29:11", text: nil),
                    PlanScriptureReference(reference: "Romans 8:28", text: nil)
                ],
                stories: healingStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "For I know the plans I have for you, plans to prosper you and not to harm you, plans to give you hope and a future. And we know that in all things God works for the good of those who love him.",
                verses: [
                    VerseReference(reference: "Psalm 30:5", text: "For his anger endureth but a moment; in his favour is life: weeping may endure for a night, but joy cometh in the morning.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Jeremiah", chapter: 29, description: "Read about God's plans for your future")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Healing After Separation",
            description: "A 3-day plan for healing and hope after divorce or separation",
            category: category,
            duration: 3,
            difficulty: "intermediate",
            testament: "both",
            tags: ["divorce", "separation", "healing", "hope"],
            days: days
        )
    }
    
    private func createCaregivingPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.SpecialCircumstances.caregiving]
        let relevantPrayers = findPrayersByCategory(PrayerType.SpecialCircumstances.caregiving, in: prayers)
        let serviceStories = findStoriesByCategory("service", in: stories) + findStoriesByCategory("compassion", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Serving with Love
        days.append(PlanDay(
            dayNumber: 1,
            title: "Serving with Love",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Galatians 5:13", text: nil),
                    PlanScriptureReference(reference: "1 Peter 4:10", text: nil)
                ],
                stories: serviceStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "You, my brothers and sisters, were called to be free. But do not use your freedom to indulge the flesh; rather, serve one another humbly in love. Each of you should use whatever gift you have received to serve others.",
                verses: [
                    VerseReference(reference: "Matthew 25:40", text: "And the King shall answer and say unto them, Verily I say unto you, Inasmuch as ye have done it unto one of the least of these my brethren, ye have done it unto me.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Galatians", chapter: 5, description: "Read about serving one another in love")
                ]
            )
        ))
        
        // Day 2: Strength for the Journey
        days.append(PlanDay(
            dayNumber: 2,
            title: "Strength for the Journey",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Isaiah 40:31", text: nil),
                    PlanScriptureReference(reference: "2 Corinthians 12:9", text: nil)
                ],
                stories: serviceStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Those who hope in the Lord will renew their strength. They will soar on wings like eagles. My grace is sufficient for you, for my power is made perfect in weakness.",
                verses: [
                    VerseReference(reference: "Philippians 4:13", text: "I can do all things through Christ which strengtheneth me.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Isaiah", chapter: 40, description: "Read about renewing strength")
                ]
            )
        ))
        
        // Day 3: Compassion and Rest
        days.append(PlanDay(
            dayNumber: 3,
            title: "Compassion and Rest",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Matthew 11:28-30", text: nil),
                    PlanScriptureReference(reference: "Colossians 3:12", text: nil)
                ],
                stories: serviceStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Come to me, all you who are weary and burdened, and I will give you rest. Clothe yourselves with compassion, kindness, humility, gentleness and patience.",
                verses: [
                    VerseReference(reference: "Psalm 23:2-3", text: "He maketh me to lie down in green pastures: he leadeth me beside the still waters. He restoreth my soul: he leadeth me in the paths of righteousness for his name's sake.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Matthew", chapter: 11, description: "Read about finding rest in Jesus")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Caring with Compassion",
            description: "A 3-day plan for caregivers with strength and compassion",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["caregiving", "service", "compassion", "strength"],
            days: days
        )
    }
    
    private func createCelebratingSuccessPlan(prayers: [Prayer], stories: [BibleStory]) -> ReadingPlan {
        let category = [PrayerType.SpecialCircumstances.celebratingSuccess]
        let relevantPrayers = findPrayersByCategory(PrayerType.SpecialCircumstances.celebratingSuccess, in: prayers)
        let gratitudeStories = findStoriesByCategory("gratitude", in: stories) + findStoriesByCategory("blessing", in: stories)
        
        var days: [PlanDay] = []
        
        // Day 1: Giving Thanks
        days.append(PlanDay(
            dayNumber: 1,
            title: "Giving Thanks",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "1 Thessalonians 5:18", text: nil),
                    PlanScriptureReference(reference: "Psalm 100:4", text: nil)
                ],
                stories: gratitudeStories.prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Give thanks in all circumstances; for this is God's will for you in Christ Jesus. Enter his gates with thanksgiving and his courts with praise.",
                verses: [
                    VerseReference(reference: "Psalm 103:2", text: "Bless the Lord, O my soul, and forget not all his benefits:", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Psalms", chapter: 100, description: "Read about giving thanks to the Lord")
                ]
            )
        ))
        
        // Day 2: Humility in Success
        days.append(PlanDay(
            dayNumber: 2,
            title: "Humility in Success",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Proverbs 16:18", text: nil),
                    PlanScriptureReference(reference: "James 4:10", text: nil)
                ],
                stories: gratitudeStories.dropFirst(1).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(1).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "Pride goes before destruction, a haughty spirit before a fall. Humble yourselves before the Lord, and he will lift you up.",
                verses: [
                    VerseReference(reference: "1 Corinthians 4:7", text: "For who maketh thee to differ from another? and what hast thou that thou didst not receive? now if thou didst receive it, why dost thou glory, as if thou hadst not received it?", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Proverbs", chapter: 16, description: "Read about humility and pride")
                ]
            )
        ))
        
        // Day 3: Using Success for Good
        days.append(PlanDay(
            dayNumber: 3,
            title: "Using Success for Good",
            content: DayContent(
                scripture: [
                    PlanScriptureReference(reference: "Luke 12:48", text: nil),
                    PlanScriptureReference(reference: "1 Timothy 6:17-18", text: nil)
                ],
                stories: gratitudeStories.dropFirst(2).prefix(1).map { story in
                    StoryReference(storyId: story.id, title: story.title, reference: story.referenceDisplay)
                },
                prayers: relevantPrayers.dropFirst(2).prefix(1).map { prayer in
                    PrayerReference(prayerId: prayer.id, title: prayer.title, text: nil)
                },
                reflection: "From everyone who has been given much, much will be demanded. Command those who are rich in this present world to be rich in good deeds, and to be generous and willing to share.",
                verses: [
                    VerseReference(reference: "Proverbs 11:25", text: "The liberal soul shall be made fat: and he that watereth shall be watered also himself.", type: "memory-verse")
                ],
                bibleReading: [
                    BibleReadingReference(book: "Luke", chapter: 12, description: "Read about being faithful with what you've been given")
                ]
            )
        ))
        
        return ReadingPlan(
            title: "Celebrating with Gratitude",
            description: "A 3-day plan to celebrate success with humility and gratitude",
            category: category,
            duration: 3,
            difficulty: "beginner",
            testament: "both",
            tags: ["success", "gratitude", "humility", "blessing"],
            days: days
        )
    }
}

