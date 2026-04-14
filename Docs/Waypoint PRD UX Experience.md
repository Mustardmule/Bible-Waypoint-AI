# Bible Waypoint — Product Requirements Document
## Version: V3 (Guided Conversational Experience)

---

# 0. Purpose

This document defines exactly how Bible Waypoint must be built — including what it looks like, how it behaves moment-to-moment, and how it must feel to the user.

This is NOT a traditional mobile app.
This is NOT a chat app.
This IS a **guided, intentional, conversational interface** that produces structured spiritual experiences.

Powered by:
- Apple Foundation Models (Apple Intelligence)
- Structured local content
- Deterministic + AI hybrid architecture

---

# 1. Product Vision

The user does not navigate the app.
The app reshapes itself around the user.

**But the app must never feel silent, static, or unaware of the user.**

Every user action must produce an immediate, visible, meaningful response.

---

# 2. UX Model — Guided Conversational Experience

## 2.1 What This Is

Bible Waypoint uses a **guided conversational interface**.

It is NOT:
- A chat app with message history
- A static content screen
- A feature-driven dashboard

It IS:
- A single adaptive surface that responds to the user
- A system that acknowledges input, processes visibly, and delivers meaning
- A companion that remembers who the user is and uses that knowledge

## 2.2 How It Must Feel

The interface must feel:

| Quality | Meaning |
|---|---|
| **Responsive** | User input triggers immediate acknowledgment |
| **Aware** | System references what the user actually said |
| **Directed** | Every interaction moves toward a meaningful outcome |
| **Calm** | Not noisy, not chatty — purposeful and still |
| **Alive** | Never silent, never frozen, always in motion toward something |

## 2.3 App State Model

```swift
enum AppState {
    case onboarding(OnboardingState)
    case idle                           // waiting, soft prompt visible
    case listening                      // user is typing or speaking
    case acknowledging(String)          // system responds to input immediately
    case generating(GenerationStage)    // visible progress, staged messages
    case experience(ExperienceModel)    // final composed output
}

enum GenerationStage {
    case understanding   // "Understanding what you're going through..."
    case retrieving      // "Finding relevant scripture..."
    case composing       // "Preparing your reflection..."
}
```

## 2.4 Core Interaction Loop (Required)

This is the required sequence for every user interaction. No shortcuts.

```
1. User expresses something (text or voice)
2. System immediately acknowledges (< 300ms)
3. System shows visible generation progress (staged messages)
4. System delivers composed experience
5. System offers a clear next action
```

**The system must NEVER go directly from input to output without steps 2 and 3.**

## 2.5 Acknowledgment Layer (Required — This Was Missing)

After every user input, the system must:

1. **Respond immediately** with a short, warm, contextually aware message
2. **Reference what the user said** — not a generic confirmation
3. **Set the tone** for the experience about to be generated

### Acknowledgment Examples

| User Input | System Acknowledgment |
|---|---|
| "I feel overwhelmed" | "That sounds heavy. Let's find something grounding for you." |
| "I need guidance on a big decision" | "Big decisions deserve clarity. Let's sit with that for a moment." |
| "I'm grateful today" | "That's a good place to start. Let's deepen that." |
| "I'm struggling with doubt" | "Doubt is honest. Scripture has room for it. Let's go there." |

### Rules for Acknowledgment

- Maximum 2 sentences
- Must feel human, not robotic
- Must NOT say "Great!" or "Sure!" or "Of course!"
- Must reference the emotional content of the user's input
- Must transition naturally into the generation phase

## 2.6 Generation Feedback (Required — This Was Missing)

During generation, the system must display staged progress messages.

```swift
// Required: Show these in sequence during generation
let generationMessages = [
    GenerationStage.understanding: "Understanding what you're going through...",
    GenerationStage.retrieving: "Finding something meaningful for you...",
    GenerationStage.composing: "Preparing your reflection..."
]
```

Rules:
- Do NOT reuse the idle screen as the loading state
- Each stage must be visually distinct
- Transition between stages with subtle animation
- The user must always know the system is working

## 2.7 The Home Screen IS the AI (Core Concept — Currently Missing)

This is the foundational concept the current build has not implemented.

The home screen is NOT:
- A static form waiting for user input
- A fixed prompt with hardcoded chips
- A neutral entry point into a generation pipeline

The home screen IS:
- The primary AI interaction surface
- Already active and aware of the user before they type anything
- Dynamically generated on every session open using user profile + context
- Capable of multi-turn interaction before an experience is composed

### What This Means in Practice

When the user opens the app, Apple FM has already run.

The system has already:
1. Loaded the UserProfile (onboarding + settings + session history)
2. Constructed the ContextObject
3. Generated a personalized opening prompt — not "What are you going through?" every time
4. Generated 4 context-aware suggestion chips specific to this user right now
5. Optionally surfaced a brief opening line to set tone

The user sees a surface that already knows them. Not a blank form.

---

### Opening Prompt — Dynamic, AI-Generated

The main prompt text must NOT be hardcoded. It must be generated by Apple FM using the ContextObject.

| Context | Generated Prompt |
|---|---|
| First session, motivation = peace | "You mentioned looking for peace. What's stirring in you today?" |
| Returning user, last session = anxiety | "Welcome back. How are you feeling since last time?" |
| Morning session, familiarity = beginner | "Good morning. What's on your heart today?" |
| Onboarding: Grief & Loss selected | "This is a safe place to bring what's heavy. What's with you today?" |
| Seasonal = true, currently Lent | "We're in a season of reflection. What are you carrying into it?" |

The prompt adapts. It must never feel the same twice.

---

### Suggestion Chips — Dynamic, AI-Generated

The 4 chips must NOT be hardcoded.

**Current broken state:**
```
I need peace        I feel overwhelmed
I need direction    I'm struggling
```
These are static. Same for every user every time. This is the lo-fi prototype problem.

**Required behavior:**
- Chips generated by Apple FM on each session open
- Generated using: motivation[], emotional_state[], session history, time of day, seasonal context
- Chips feel specific to this user, not generic to all users

Example chips for a user whose onboarding shows grief + wanting to know God better:
```
I'm still grieving        I want to understand why
Help me find hope          I need to sit with this
```

Example chips for a user whose onboarding shows gratitude + regular study:
```
I want to go deeper        Reflect on today's reading
I'm feeling grateful      What does Scripture say about...
```

Chips must feel like the app already knows what this person might need — because it does.

---

### Multi-Turn Interaction on Home Screen (Required)

The home screen must support conversational back-and-forth before an experience is generated.

The user does not have to go straight to a full experience. They can:
- Respond to a chip
- Receive a follow-up question from the system
- Clarify their emotional state
- Then receive a composed experience

This is a brief, purposeful exchange — 1 to 3 turns maximum — that gives the system what it needs to compose something meaningful.

**Example exchange:**

```
[App opens]
System: "You mentioned navigating something difficult. What's weighing on you today?"

[User taps chip: "I'm still grieving"]
System: "I'm sorry. Is this something recent, or something you've been carrying for a while?"

[User types: "It's been months but it still hits me"]
System: "That kind of grief doesn't follow a schedule. Let me find something that sits with you in it."

→ Experience generates
```

This is the difference between a pipeline and a companion.

---

### What Apple FM Must Do on Home Screen Open

On every session open, before the user interacts, the system must run two FM calls:

**Call 1 — Generate opening prompt:**
- System instruction: Generate a single short opening prompt (max 12 words) that feels personal to this user. Do not use generic phrases like "What are you going through?" Use the user profile and session history to make it specific.
- Input: ContextObject as string
- Output: Single prompt string — replaces the hardcoded heading

**Call 2 — Generate suggestion chips:**
- System instruction: Generate exactly 4 short suggestion phrases (3–6 words each) that feel specific to this user's emotional state and motivation. These should sound like things this particular person might say or need today. Return as JSON array only.
- Input: ContextObject as string
- Output: JSON array of 4 strings — replaces hardcoded chips

Both calls run silently on session open. The user sees a personalized, responsive surface immediately.

---

### Clarification Prompts — AI-Generated, Not Hardcoded

When the system needs more context before generating an experience, the clarification must be AI-generated.

**Wrong (current approach):**
Hardcoded: "I want to understand better — are you feeling overwhelmed, discouraged, or something else?"

**Required:**
Generated dynamically based on what the user actually said + their profile.

- System instruction: Generate a single empathetic clarifying question based on the user's input and profile. Keep it under 15 words. Do not list options — ask one open question.
- Input: user input + ContextObject
- Output: Single question string

---

## 2.7 UI Structure — Actual Built Screens

### Idle / Home Screen (Built — Do Not Rebuild)
- Prompt: "What are you going through?"
- Subtext: "Share what's on your heart"
- Text input: "I'm feeling..." placeholder
- 4 suggestion chips (context-aware, sourced from Seeders)
- "Just read scripture →" link → opens Read Mode
- Top nav: hamburger menu (left), Waypoint logo (center), Read Mode icon + overflow menu (right)

### Experience Screen (Built — Extend, Do Not Rebuild)
The experience screen renders the composed output. The existing layout is:
- Italicized reflection header (top of scroll area)
- Scripture card: verse text, reference (e.g. Philippians 4:6–7), "Tap to read more", book icon (→ Read Mode at that passage)
- Prayer text block
- Action step card
- Bottom action bar: **Listen / Journal / Save**
- Persistent text input at very bottom with send button (always visible)

**What must be added to this screen (missing layer):**
- Acknowledgment message — appears immediately after user submits input, before generation begins
- Staged generation feedback — replaces acknowledgment as generation progresses, before experience renders

### Waypoints Screen (Built — Do Not Rebuild)
Called "Your Waypoints" in the UI. This is the session history log.
- "+ New Moment" button at top
- Entries grouped by date (TODAY, etc.)
- Each entry: user input as title + scripture snippet preview + timestamp
- Done button to dismiss

### Settings Screen (Built — Do Not Rebuild)
Existing settings the generation system must read and respect:
- **Tone** — e.g. "Gentle & Comforting"
- **Experience Depth** — e.g. "Brief Moment"
- **Scripture Translation** — KJV / WEB
- **Include Prayer** — toggle
- **Daily Reminders** — toggle

### Read Mode — Books of the Bible (Built — Do Not Rebuild)
- KJV / WEB translation toggle at top
- Book search field
- Books listed by testament (Old / New) and category (Law, History, Poetry, etc.)
- Tapping a book navigates to chapter list → reading surface

## 2.8 What Is NOT Built

- Tab bars
- Dashboards
- Multi-screen navigation stacks
- Infinite chat message history
- Message threads or back-and-forth logs
- Any UI that resembles a messaging app

The conversation is **ephemeral and purpose-driven**. Each exchange leads to one composed experience, then resets gracefully.

---

# 2a. Apple FM Prompt Specifications (Required)

This section defines exactly what goes into each Apple FM call and what must come out. Without this, Cursor will make generic calls that produce generic output.

---

### FM Call 1 — Home Screen Opening Prompt

**When:** On every session open, before user interaction.

**System instruction:**
You are a calm, spiritually aware companion. The user has a personal profile. Generate a single opening prompt (max 12 words) that feels personal and specific to them. Never use "What are you going through?" or generic variants. Reference their emotional context or motivations if available. Be warm, not clinical.

**Input:** ContextObject fields as plain text:
```
Motivation: [motivation array joined]
Emotional state: [emotional_state array joined]  
Familiarity: [scripture_familiarity]
Last session: [last session input if exists]
Season: [current liturgical season if seasonal_preference = true]
```

**Output:** Single string. Max 12 words. No punctuation beyond a question mark.

---

### FM Call 2 — Suggestion Chips

**When:** On every session open, simultaneously with Call 1.

**System instruction:**
Generate exactly 4 short suggestion phrases (3–6 words each). These should sound like things this specific user might say or feel today, based on their profile. They should feel emotionally honest and specific — not generic. Return a JSON array only. No explanation, no markdown.

**Input:** Same ContextObject as Call 1.

**Output:** JSON array of exactly 4 strings.
```json
["I'm still grieving", "Help me find hope", "I want to understand why", "I need to sit with this"]
```

---

### FM Call 3 — Acknowledgment Response

**When:** Immediately after user submits input (< 300ms).

**System instruction:**
You are a calm spiritual companion. The user has just shared something. Respond with a single short acknowledgment (max 2 sentences). Rules: reference what they actually said, do not give advice, do not quote scripture, do not say "Great" or "Sure" or "Of course", set a tone of care and movement toward something meaningful.

**Input:**
```
User said: [raw user input]
Their motivation: [motivation]
Their emotional state: [emotional_state]
```

**Output:** 1–2 sentences. Plain text. This appears immediately on screen before generation begins.

---

### FM Call 4 — Reflection Block

**When:** During experience generation, after scripture has been retrieved.

**System instruction:**
You are writing a personalized spiritual reflection. Rules: reference the user's input directly in the first sentence, align tone with their motivation, adjust depth to their familiarity level, do not give advice, do not moralize, do not use religious clichés, write as if speaking directly to one person. Max [depth-based word count: Brief=80, Standard=150, Deep=250].

**Input:**
```
User said: [raw user input]
Selected scripture: [verse text + reference]
Motivation: [motivation]
Familiarity: [scripture_familiarity]
Tone: [settings tone]
Depth: [settings experience depth]
Inferred intent: [classified intent]
```

**Output:** Plain text reflection. No headers. No bullet points.

---

### FM Call 5 — Prayer Block

**When:** During experience generation, if Include Prayer = true.

**System instruction:**
Write a short personal prayer in first person. The prayer should feel specific to this user's situation — not templated. Match the tone of the reflection. Do not use archaic language unless the user's familiarity level is advanced and translation is KJV. Max 60 words. Begin with "Lord," or "Father," or "God,".

**Input:**
```
User said: [raw user input]
Reflection generated: [reflection text]
Motivation: [motivation]
Tone: [settings tone]
Translation preference: [KJV or WEB]
```

**Output:** Plain text prayer. First person. Max 60 words.

---

### FM Call 6 — Next Action Suggestion

**When:** After experience is fully rendered.

**System instruction:**
Suggest one simple, concrete spiritual next step for the user based on their situation. It should feel achievable today. Max 15 words. Do not repeat the reflection. Do not be generic ("read your Bible"). Make it specific to what they shared.

**Input:**
```
User said: [raw user input]
Intent: [classified intent]
Experience generated: [brief summary]
```

**Output:** Single sentence. Rendered in the Action Step card.

---

# 2b. Apple Foundation Models — Integration Wiring (Critical Missing Layer)

## The Problem

Apple Foundation Models is already integrated into the app as a dependency. It is not being called. The app renders static or placeholder content instead of using FM to generate personalized output.

This section defines exactly where FM must be called, what triggers each call, what gets passed in, and how the output wires to the existing UI.

---

## The Six Integration Points — When FM Must Fire

### Integration Point 1 — Session Open (Home Screen Load)

**Trigger:** App becomes active / home screen appears
**What must happen:**

```swift
// 1. Load UserProfile from local storage
let profile = UserProfile.load()

// 2. Build ContextObject
let context = ContextObject.build(from: profile, sessionHistory: SessionLog.recent())

// 3. Fire two FM calls concurrently
async let openingPrompt = FoundationModel.generate(
    systemPrompt: Prompts.homescreenOpening,
    userInput: context.asString()
)
async let chips = FoundationModel.generate(
    systemPrompt: Prompts.suggestionChips,
    userInput: context.asString()
)

// 4. When both resolve, update home screen UI
let (prompt, chipJSON) = await (openingPrompt, chips)
homeScreen.updatePrompt(prompt)
homeScreen.updateChips(JSON.parse(chipJSON))
```

**UI components that receive output:**
- The heading text ("What are you going through?") → replaced with FM-generated prompt
- The 4 suggestion chips → replaced with FM-generated chips parsed from JSON

**Must not block app launch.** Show skeleton/placeholder while FM runs. Replace when ready.

---

### Integration Point 2 — User Submits Input

**Trigger:** User taps send button or selects a chip
**What must happen immediately (< 300ms):**

```swift
func onUserSubmit(input: String) {
    // 1. Update app state
    appState = .acknowledging

    // 2. Classify intent synchronously (keyword matching — fast)
    let intent = IntentClassifier.classify(input)

    // 3. Fire acknowledgment FM call immediately
    Task {
        let ack = await FoundationModel.generate(
            systemPrompt: Prompts.acknowledgment(intent: intent),
            userInput: input
        )
        // 4. Show acknowledgment on screen immediately
        experienceView.showAcknowledgment(ack)
        appState = .generating(.understanding)

        // 5. Begin full generation pipeline
        await generateExperience(input: input, intent: intent)
    }
}
```

**UI components that receive output:**
- Acknowledgment text appears at top of experience view before experience renders

---

### Integration Point 3 — Scripture Retrieval (Deterministic — No FM)

**Trigger:** After intent is classified
**What must happen:**

```swift
func retrieveScripture(intent: Intent, context: ContextObject) -> VerseModel {
    // Deterministic — no FM call here
    // Filter local scripture dataset by tag matching
    let candidates = ScriptureDB.filter(
        emotionTags: intent.emotionTags,
        themeTags: context.motivation.themeTags,
        tone: context.toneType,
        depth: context.scriptureDepth
    )
    return candidates.weightedRandom() // weighted, not random
}
```

**This is not an FM call.** Scripture comes from local content only. FM never generates scripture text.

Update generation stage indicator: `.retrieving` → "Finding relevant scripture..."

---

### Integration Point 4 — Reflection Generation (FM Call)

**Trigger:** After scripture is retrieved
**What must happen:**

```swift
appState = .generating(.composing)

let reflection = await FoundationModel.generate(
    systemPrompt: Prompts.reflection(
        intent: intent,
        motivation: context.motivation,
        familiarity: context.scripturesFamiliarity,
        tone: context.toneType,
        depth: context.experienceDepth
    ),
    userInput: """
    User said: \(userInput)
    Selected scripture: \(verse.text) — \(verse.reference)
    """
)
```

**UI component that receives output:**
- Italicized reflection header at top of experience view

---

### Integration Point 5 — Prayer Generation (FM Call, Conditional)

**Trigger:** After reflection, only if `Settings.includePrayer == true`

```swift
if Settings.includePrayer {
    let prayer = await FoundationModel.generate(
        systemPrompt: Prompts.prayer(
            tone: context.toneType,
            translation: Settings.scriptureTranslation
        ),
        userInput: """
        User said: \(userInput)
        Reflection: \(reflection)
        """
    )
    experience.add(.prayer(prayer))
}
```

**UI component that receives output:**
- Prayer text block in experience view

---

### Integration Point 6 — Action Step Generation (FM Call)

**Trigger:** After reflection (concurrent with prayer if prayer is enabled)

```swift
let actionStep = await FoundationModel.generate(
    systemPrompt: Prompts.actionStep(intent: intent),
    userInput: userInput
)
experience.add(.nextAction(actionStep))
```

**UI component that receives output:**
- "Choose one small step..." action card at bottom of experience view

---

## App State Flow (Complete)

```
App opens
  → load UserProfile
  → build ContextObject
  → [FM] generate opening prompt + chips
  → homeScreen renders with personalized content    ← currently broken

User submits input
  → classify intent (keyword match)
  → [FM] generate acknowledgment                   ← currently broken
  → show acknowledgment on screen
  → retrieve scripture (local, deterministic)
  → [FM] generate reflection                       ← currently broken
  → [FM] generate prayer (if enabled)              ← currently broken
  → [FM] generate action step                      ← currently broken
  → render full ExperienceModel
  → auto-save to Waypoints                         ← verify this is wired
```

**Every line marked "currently broken" is an FM call that exists in the integration but is not being invoked.**

---

## Prompt Templates Object (Swift)

All FM system prompts must be stored in a single `Prompts` struct, not scattered inline:

```swift
struct Prompts {
    static let homescreenOpening = """
        You are a calm, spiritually aware companion. Generate a single opening         prompt (max 12 words) that feels personal to this user based on their         profile. Never use "What are you going through?" or generic variants.         Reference their emotional context or motivations. Be warm, not clinical.
        """

    static let suggestionChips = """
        Generate exactly 4 short suggestion phrases (3-6 words each) specific         to this user's emotional state and motivation. Sound like things this         person might say today. Return JSON array only. No explanation.
        """

    static func acknowledgment(intent: Intent) -> String {
        """
        You are a calm spiritual companion. The user just shared something.         Respond with 1-2 sentences that acknowledge what they said.         Reference their actual words. Do not give advice. Do not quote scripture.         Do not say Great, Sure, Of course, or Absolutely.         Their emotional state is: \(intent.rawValue).         Set a tone of care and movement toward something meaningful.
        """
    }

    static func reflection(intent: Intent, motivation: [String], 
                          familiarity: String, tone: ToneType, 
                          depth: ExperienceDepth) -> String {
        """
        Write a short spiritual reflection. Rules: reference the user's input         directly in the first sentence. Align tone with: \(tone.rawValue).         Adjust depth to familiarity level: \(familiarity).         Do not give advice. Do not moralize. Do not use religious clichés.         Write as if speaking to one specific person.         Max word count: \(depth.wordCount) words.
        """
    }

    static func prayer(tone: ToneType, translation: String) -> String {
        """
        Write a short personal prayer in first person. Specific to the user's         situation — not templated. Match tone: \(tone.rawValue).         \(translation == "KJV" ? "Use traditional language." : "Use contemporary language.")         Max 60 words. Begin with Lord, Father, or God.
        """
    }

    static func actionStep(intent: Intent) -> String {
        """
        Suggest one simple, concrete spiritual next step. Achievable today.         Max 15 words. Specific to: \(intent.rawValue).         Not generic. Not preachy. Do not say "read your Bible."
        """
    }
}
```

---

## What Cursor Must Do (Direct Instructions)

1. **Find where FoundationModel (or equivalent) is imported and available in the codebase**
2. **Do not re-integrate or reinstall — it is already there**
3. **Add the six integration points above to the appropriate view models / coordinators**
4. **Wire FM output directly to the existing UI components** — do not create new views
5. **Test each integration point independently** before wiring the full pipeline

The FM is not the problem. The calls are not being made. Make the calls.

---

```
User Input
→ Context Builder          ← merges profile + session + inferred intent
→ Intent Classifier        ← determines emotional/spiritual category
→ Acknowledgment Generator ← immediate short response (Apple FM)
→ Content Retrieval        ← local scripture + seeders, tag-matched
→ Experience Composer      ← assembles blocks in order
→ AI Refinement            ← personalizes reflection + prayer (Apple FM)
→ UI Renderer              ← displays ExperienceModel
→ Next Action Suggester    ← offers forward path
```

---

# 4. AI System

### Must Use
- Apple Foundation Models
- On-device inference only

### Apple FM Is Used For
- Generating the acknowledgment response
- Generating contextual reflections (personalized to user input + profile)
- Generating prayers (tone-matched to user + onboarding)
- Generating staged generation messages (contextual, not canned)

### Apple FM Must NOT
- Generate scripture text (use local content only)
- Replace the content retrieval system

---

# 5. Content System

```
ContentAssets/
├── Scripture/          ← tagged by intent, emotion, theme
├── Seeders/            ← starter prompts, suggestion chips
└── Images/             ← visual assets for experience surface
```

All content is local. No network dependency for content.

Scripture is **never randomly selected**. Always tag-matched to intent + context.

---

# 6. Context Object (Required for All Generation)

Before any generation call, the system must construct this object:

```json
{
  "motivation": "string",
  "emotional_state": "string",
  "scripture_familiarity": "string",
  "tone_preference": "string",
  "experience_depth": "string",
  "user_input": "string",
  "inferred_intent": "string",
  "session_count": "integer"
}
```

This object is passed to every generation call. It is not optional.

---

# 7. Onboarding

## 7.1 Status

Onboarding UI is **fully built — do not rebuild it.**

The screens, step progression, selection UI, and "Begin Your Journey" completion flow are complete. The data is collected and saved.

**The problem: onboarding data is currently saved but never used in generation.**

This section defines exactly how each onboarding answer must wire into the generation system.

---

## 7.2 Onboarding Steps (Actual Built Screens)

### Step 1 of 4 — Motivation
**Prompt:** "What's drawing you here today?"
**UI:** Multi-select. Select all that resonate.

Options:
- I need peace and comfort
- I want to know God better
- I'm navigating something difficult
- I'm curious and want to learn
- I want to make this a regular part of my life
- I'm preparing to serve others

**Stored as:** `motivation[]` (array, multi-select)

---

### Step 2 of 4 — Emotional State
**Prompt:** "What's been weighing on your heart?"
**UI:** Multi-select. "Choose the ones that best describe it."

Options (labeled "WHAT YOU'RE FEELING"):
- Grief & Loss
- Anxiety & Fear
- Depression & Discouragement
- Loneliness
- Anger & Resentment
- Gratitude & Joy
- Stress & Overwhelm

**Stored as:** `emotional_state[]` (array, multi-select)

---

### Step 3 of 4 — Scripture Familiarity
**Prompt:** "How familiar are you with Scripture?"
**UI:** Single-select.

Options:
- I'm just beginning to explore
- I've read some, but I'm still learning
- I'm comfortable reading and studying
- I regularly study or teach from Scripture

**Stored as:** `scripture_familiarity` (single value)

---

### Step 4 of 4 — Seasonal Content
**Prompt:** "Would you like your experience to follow the Christian calendar?"
**Sub-label:** "Includes Advent, Lent, Easter, and Christmas themes"
**UI:** Toggle — "Observe Seasonal Content"

Completion message:
> "You're all set! Your personalized spiritual experience is ready to begin."

**Stored as:** `seasonal_preference` (boolean)

**CTA:** "Begin Your Journey →"

---

## 7.3 Onboarding → Context Object Wiring (Required)

This is what is currently broken. Every field collected in onboarding must actively populate the Context Object used in all generation calls.

```swift
// Onboarding output maps directly to Context Object fields:

UserProfile.motivation[]        → ContextObject.motivation
UserProfile.emotional_state[]   → ContextObject.emotional_state
UserProfile.scripture_familiarity → ContextObject.scripture_familiarity
UserProfile.seasonal_preference → ContextObject.seasonal_preference
```

**This wiring must happen before the first experience is generated.** If UserProfile exists, it must be loaded into every ContextObject at session start.

---

## 7.4 How Each Field Must Affect Generation

### motivation[]

| Selected Motivation | Tone Applied | Scripture Bias |
|---|---|---|
| I need peace and comfort | Calming, gentle, reassuring | Peace, rest, comfort tags |
| I want to know God better | Teaching, contextual | Devotional, doctrinal tags |
| I'm navigating something difficult | Grounding, honest, steady | Guidance, strength tags |
| I'm curious and want to learn | Explanatory, engaged | Context-rich passages |
| I want to make this a regular part of my life | Encouraging, habitual | Consistency, faithfulness tags |
| I'm preparing to serve others | Outward-focused, purposeful | Service, calling tags |

Multiple motivations selected → blend tone proportionally. If "peace" and "navigating difficulty" both selected → calming + grounding.

---

### emotional_state[]

Emotional state from onboarding primes the intent classifier for the first session. It is **not** re-asked on every interaction — it is background context.

| Selected Emotion | Intent Bias |
|---|---|
| Grief & Loss | grief, loss, lament |
| Anxiety & Fear | anxiety, fear, trust |
| Depression & Discouragement | hope, encouragement, presence |
| Loneliness | belonging, presence, community |
| Anger & Resentment | peace, justice, forgiveness |
| Gratitude & Joy | celebration, praise, abundance |
| Stress & Overwhelm | rest, peace, surrender |

---

### scripture_familiarity

| Value | Effect on Generation |
|---|---|
| Beginning to explore | Simplified language, references explained, shorter reflections |
| Read some, still learning | Standard depth, moderate context |
| Comfortable reading and studying | Full depth, minimal simplification |
| Regularly study or teach | Maximum depth, scholarly references permitted |

---

### seasonal_preference

If `true`: check current liturgical season (Advent, Lent, Easter, Ordinary Time, Christmas) and apply seasonal tag bias to scripture selection.

If `false`: ignore liturgical calendar entirely.

---

## 7.5 First Experience After Onboarding

After "Begin Your Journey" is tapped, the system must NOT show a blank idle screen.

Required sequence:

1. **Transition to home screen**
2. **System generates a personalized greeting** using onboarding data:
   > Example: "It sounds like you're looking for peace and navigating something difficult. Let's begin there."
3. **System immediately offers a first guided prompt** based on emotional state + motivation
4. **First generated experience must use onboarding context** — not generic defaults

The user must feel immediately known.

---

# 8. Personalization System

## 8.1 Principle

Bible Waypoint adapts every experience to who the user is.

### Motivation → Tone
| Motivation | Tone Applied |
|---|---|
| Peace and comfort | Calming, reassuring, gentle |
| Understanding Scripture | Teaching, contextual, explanatory |
| Guidance | Directive, clarifying, purposeful |
| Gratitude | Warm, celebratory, expansive |

### Familiarity → Depth
| Familiarity | Behavior |
|---|---|
| Beginner | Simplified language, references explained |
| Intermediate | Standard depth, moderate context |
| Advanced | Increased depth, reduced simplification |

## 8.2 User Profile Model

```json
{
  "onboarding_inputs": {},
  "settings": {},
  "inferred_preferences": {},
  "session_count": 0,
  "last_updated": "timestamp"
}
```

Profile must:
- Be editable post-onboarding
- Evolve with use (future-ready architecture)
- Never permanently lock to initial onboarding answers

---

# 9. Intent Classification

## Supported Intents

- `anxiety` / `overwhelm`
- `grief` / `loss`
- `loneliness`
- `anger` / `resentment`
- `doubt` / `questioning`
- `purpose` / `direction`
- `guidance` / `decision`
- `gratitude`
- `peace` / `rest`
- `joy` / `celebration`

## Keyword Mapping (v1 — Rule-Based)

A full ML classifier is not required. Keyword + phrase matching is sufficient for v1.

| Keywords / Phrases | → Intent |
|---|---|
| "overwhelmed", "anxious", "stressed", "can't stop worrying", "panic" | `anxiety` |
| "lost someone", "miss them", "death", "grief", "funeral", "gone" | `grief` |
| "alone", "no one", "isolated", "nobody cares", "lonely" | `loneliness` |
| "mad", "angry", "frustrated", "bitter", "resentful", "unfair" | `anger` |
| "why", "don't believe", "confused about God", "losing faith", "doubt" | `doubt` |
| "what should I do", "don't know my purpose", "calling", "lost direction" | `purpose` |
| "big decision", "don't know which way", "need guidance", "help me choose" | `guidance` |
| "thankful", "grateful", "blessed", "good day", "praise" | `gratitude` |
| "need rest", "burned out", "exhausted", "need peace", "worn out" | `peace` |

**If multiple intents match:** choose the strongest emotional signal.
**If no intent matches:** trigger clarification prompt (see FM Call 6 spec in Section 2a).

---

Classify every user input before generation. This does not require ML.
A rule-based keyword-assisted system is sufficient.

Supported intents:
- `anxiety` / `overwhelm`
- `grief` / `loss`
- `purpose` / `direction`
- `gratitude`
- `guidance` / `decision`
- `doubt` / `questioning`
- `peace` / `rest`
- `joy` / `celebration`

When intent confidence is low → trigger clarification:
> "I want to understand better — are you feeling overwhelmed, discouraged, or something else?"

Clarification must NOT be random or triggered unnecessarily.

---

# 9a. Scripture Tagging Schema (Required)

All scripture in the local content system must be tagged. Untagged scripture must not be used in generation.

## Tag Categories

Every verse must have tags in all four categories:

| Category | Values |
|---|---|
| `emotion` | anxiety, grief, loneliness, anger, doubt, peace, joy, gratitude, fear, hope |
| `theme` | trust, surrender, strength, hope, purpose, presence, forgiveness, rest, calling, community |
| `tone` | comforting, instructive, corrective, celebratory, lament |
| `depth` | simple, moderate, theological |

## Tagging Example

**Psalm 23:4** — "Even though I walk through the valley of the shadow of death, I will fear no evil, for you are with me."
- emotion: `fear`, `anxiety`, `grief`
- theme: `trust`, `presence`
- tone: `comforting`
- depth: `simple`

**Philippians 4:6–7** — "Do not be anxious about anything..."
- emotion: `anxiety`, `peace`
- theme: `trust`, `surrender`
- tone: `comforting`, `instructive`
- depth: `simple`

**Romans 8:28** — "And we know that in all things God works for the good..."
- emotion: `doubt`, `grief`, `hope`
- theme: `trust`, `purpose`
- tone: `instructive`
- depth: `moderate`

---

# 9b. Tone Type System (Required)

Four explicit tone types govern all generated output. These are not vague descriptors — they define the voice, pace, and style of reflection and prayer.

| Tone Type | Voice | Pace | Used When |
|---|---|---|---|
| `pastoral` | Gentle, warm, reassuring | Slow, unhurried | grief, loneliness, anxiety, peace |
| `teaching` | Clear, contextual, explanatory | Measured, informative | doubt, purpose, guidance — especially for beginner/intermediate familiarity |
| `direct` | Short, grounding, steady | Crisp | anger, overwhelm, crisis-adjacent |
| `reflective` | Thoughtful, open, spacious | Slow | gratitude, joy, purpose — especially advanced familiarity |

## Motivation → Tone Mapping

| Onboarding Motivation | Primary Tone | Secondary Tone |
|---|---|---|
| I need peace and comfort | `pastoral` | — |
| I want to know God better | `teaching` | `reflective` |
| I'm navigating something difficult | `pastoral` | `direct` |
| I'm curious and want to learn | `teaching` | — |
| I want to make this a regular part of my life | `reflective` | `pastoral` |
| I'm preparing to serve others | `reflective` | `teaching` |

When multiple motivations are selected, blend the primary tones proportionally in the FM prompt.

---

# 10. Scripture Selection

Scripture is NEVER randomly selected.

### Selection Flow
1. Classify user input → determine intent category
2. Combine intent with onboarding motivation
3. Query local scripture dataset using matched tags

### Tag Matching Example
```
Input: "I feel overwhelmed"
Motivation: "peace"
→ prioritize tags: [peace, anxiety, rest, trust, comfort]
```

---

# 10a. Acknowledgment Copy — Per Intent (Required)

The acknowledgment response must be generated by FM (see Section 2a, Call 3), but the system instruction must reference intent-appropriate tone. These examples define the quality bar:

| Intent | Example Acknowledgment |
|---|---|
| `anxiety` | "That sounds like a lot to carry. Let's find something to steady you." |
| `grief` | "I'm really sorry you're going through that. Let's sit with it for a moment." |
| `loneliness` | "That kind of quiet is hard. You're not as alone as it feels." |
| `anger` | "That's a real feeling. Let's bring it somewhere honest." |
| `doubt` | "That's an honest place to be. Scripture has room for it." |
| `purpose` | "It sounds like you're searching for direction. Let's look together." |
| `guidance` | "Big decisions deserve clarity. Let's sit with that." |
| `gratitude` | "That's a good place to start. Let's deepen it." |
| `peace` | "You need rest. Let's find something still." |

Rules (repeated for emphasis):
- Never say "Great!", "Sure!", "Of course!", or "Absolutely!"
- Always reference what the user actually said
- Max 2 sentences
- Must transition naturally toward generation

---

# 10b. Action Step Copy — Per Intent (Required)

Each experience must end with one grounded, specific action. Not preachy. Not generic. Immediately doable.

| Intent | Example Action Step |
|---|---|
| `anxiety` | "Take one minute to slow your breathing and sit with this verse." |
| `grief` | "Think of one memory that still brings warmth, even in the pain." |
| `loneliness` | "Reach out to one person today — even a short message." |
| `anger` | "Write down what you're angry about. Don't edit it. Just name it." |
| `doubt` | "Sit with the question for today. You don't have to resolve it." |
| `purpose` | "Write down one small step you can take today toward what matters." |
| `guidance` | "List what you know for certain. Start from there." |
| `gratitude` | "Name three things you're grateful for and tell someone one of them." |
| `peace` | "Set aside five minutes today with no input — just quiet." |

---

# 10c. Output Quality Standard (Critical)

This defines the quality bar for ALL generated content. Cursor must use this to evaluate its output.

## BAD output (must never produce this):

> "God is always with you. Trust Him in all things."

Why it fails:
- Does not reference what the user said
- Could apply to any user in any situation
- Feels templated and impersonal
- Offers no specific comfort or insight

## GOOD output (this is the standard):

> "You mentioned feeling overwhelmed. Scripture often meets us in that exact place — not by removing the weight instantly, but by reminding us we're not carrying it alone. Psalm 46 doesn't say 'fix everything' — it says 'be still.' That's an invitation, not a demand."

Why it works:
- References the user's exact words ("overwhelmed")
- Specific scripture with specific meaning
- Speaks to the emotional reality, not around it
- Feels written for one person, not broadcast to many

## The test:

Before any reflection or prayer is rendered, ask: **Could this exact output be shown to a different user in a different situation?**

If yes — it is not good enough. Regenerate.

---

# 11. Experience Model

```swift
struct ExperienceModel {
    var blocks: [ExperienceBlock]
    var tone: Tone
    var depth: Depth
    var context: ContextObject
}

enum ExperienceBlock {
    case verse(VerseModel)
    case prayer(PrayerModel)
    case story(StoryModel)
    case reflection(ReflectionModel)
    case audio(AudioModel)
    case nextAction(ActionModel)
}
```

### Reflection Rules

Bad:
> "God is with you in difficult times."

Good:
> "You mentioned feeling overwhelmed. Scripture often meets us in that exact place — not to fix it, but to sit with us in it."

Reflections must:
- Reference the user's actual input
- Match tone to onboarding motivation
- Adjust depth to familiarity level
- Never feel reusable across different users

### Prayer Rules
- Tone must match reflection and motivation
- Must feel specific to this user's situation
- Must NOT feel templated

---

# 12. Experience Composer

Determines block order, tone, and priority based on context object.

Default block order:
1. Verse
2. Reflection
3. Prayer (if enabled in settings)
4. Next Action

Order can adapt based on intent type. Grief may lead with reflection. Gratitude may lead with verse.

---

# 13. Input System

Supports:
- Text input
- Voice input

Suggestion chips:
- Context-aware (not random)
- Pulled from Seeders content
- Adapt to time of day, session history, and user profile

---

# 14. Settings Integration

Settings are an **existing built feature — do not rebuild or replace them**.

New generation behavior must read from and respect existing settings:

| Setting | Current Values | Effect on Generation |
|---|---|---|
| Tone | e.g. "Gentle & Comforting" | Modifies language style of reflection and prayer |
| Experience Depth | e.g. "Brief Moment" | Controls length and complexity of output |
| Scripture Translation | KJV / WEB | Determines which translation is used in verse display |
| Include Prayer | Toggle (on/off) | Toggles prayer block in experience output |
| Daily Reminders | Toggle (on/off) | Notification scheduling — does not affect generation |

Additional settings may be added over time. The settings architecture must remain extensible.

---

# 14a. Waypoints (Session History Log)

The Waypoints screen is an **existing built feature — do not rebuild or replace it**.

It is labeled **"Your Waypoints"** in the UI. It is the persistent record of past interactions and generated experiences.

Rules:
- Each completed experience is automatically saved as a Waypoint entry
- Entries show: user input as title + scripture snippet + timestamp
- Entries are grouped by date (TODAY, etc.)
- "+ New Moment" button allows users to start a new session from within the log
- The Waypoints screen is accessible but is not the primary surface
- It does not interrupt or drive the current session
- Future iterations may allow users to revisit, expand, or continue from a past Waypoint

---

# 15. Navigation Philosophy

The app minimizes navigation. It does not eliminate orientation.

The user must always know:
- Where they are
- What just happened
- What they can do next

The system guides forward. It does not strand the user in silence.

---

# 16. Read Mode

Read Mode is an **existing built feature — do not rebuild or replace it**.

Read Mode is the only traditional screen-style navigation in the app. It includes:

- Book selection
- Chapter navigation
- Page/scroll reading surface

This navigation is intentional and complete. It exists outside the adaptive conversational surface and does not conflict with the liquid UX model — it is a dedicated mode for users who want to read scripture directly.

Future iterations may deepen integration between Read Mode and the experience system (e.g. launching Read Mode from a generated verse), but the core navigation must not be modified unless explicitly instructed.

---

# 17. Safety

Crisis keyword detection runs FIRST, before any other processing.

If crisis keywords are detected:
- Do not generate a standard experience
- Surface appropriate resources immediately

---

# 18. Example Flow (Complete)

```
User opens app (not first time)
→ Idle state: soft prompt visible, suggestion chips shown

User types: "I feel overwhelmed"

→ System acknowledges immediately (< 300ms):
   "That sounds heavy. Let's find something grounding for you."

→ Generation begins:
   Stage 1: "Understanding what you're going through..."
   Stage 2: "Finding relevant scripture..."
   Stage 3: "Preparing your reflection..."

→ Experience renders:
   [Verse] Psalm 46:10 — "Be still and know that I am God."
   [Reflection] "You mentioned feeling overwhelmed. This verse doesn't ask you to fix it — it asks you to stop. Just for a moment."
   [Prayer] "Lord, the weight of this feels real. Help me find stillness even when I can't find answers..."
   [Next Action] "Want to sit with this verse, or share more about what's weighing on you?"

→ Idle state resets: input ready, chips updated
```

---

# 19. Must Build

- Intent classifier
- Context object builder
- Acknowledgment generator (Apple FM)
- Staged generation feedback UI
- Scripture tag-matching retrieval
- Experience composer
- Dynamic experience renderer
- Next action suggester

# 19a. Must Preserve (Already Built)

- Waypoints screen ("Your Waypoints") — do not rebuild, new experiences must auto-save as Waypoint entries
- Settings — do not rebuild, wire new generation behavior to existing settings
- Read Mode navigation — book, chapter, and page navigation is complete; do not rebuild or modify

---

# 20. Must NOT Build

- Tab bars
- Freestanding navigation stacks (outside of Read Mode)
- Feature pages
- Any new static layout (Read Mode layout is already built and exempt)

---

# 21. Success Criteria

- User input ALWAYS triggers an immediate acknowledgment
- System NEVER goes directly from input to output without visible progress
- Every experience reflects the user's actual words and profile
- Onboarding data is used from the very first interaction
- The app never feels silent, frozen, or unaware

---

# 22. Final Directive

Build a single adaptive spiritual interface using Apple Foundation Models and local content.

The interface must acknowledge every input, process visibly, and deliver a personalized, composed experience that references who the user is and what they actually said.

**The system must never feel silent.**