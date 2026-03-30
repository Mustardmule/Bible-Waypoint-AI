# Bible Waypoint - Swift/SwiftUI Translation Guide

## Project Overview

Bible Waypoint is a single-screen, state-driven spiritual companion app that provides a "living surface" interface. Unlike traditional multi-screen apps, it uses fluid state transitions to morph between different modes: onboarding, input, generated experience, scripture reading, settings, and history.

## Core Philosophy

- **Single Living Surface**: No traditional navigation stack or tab bars
- **State-Driven UI**: The entire interface transforms based on app state
- **Calm & Spiritual**: Warm amber/beige aesthetic with smooth animations
- **Mobile-First**: Designed specifically for iOS with gesture-friendly interactions

---

## Design System

### Color Palette

```swift
// Primary Colors
let amberBackground = LinearGradient(
    colors: [
        Color(red: 0.98, green: 0.95, blue: 0.91),  // from-amber-100
        Color(red: 1.0, green: 0.97, blue: 0.93),   // via-orange-50
        Color(red: 0.93, green: 0.95, blue: 1.0)    // to-blue-100
    ],
    startPoint: .topLeading,
    endPoint: .bottomTrailing
)

let amberText = Color(red: 0.23, green: 0.16, blue: 0.08).opacity(0.9)  // amber-950/90
let amberTextSecondary = Color(red: 0.35, green: 0.23, blue: 0.10).opacity(0.6)  // amber-900/60
let amberTextTertiary = Color(red: 0.35, green: 0.23, blue: 0.10).opacity(0.4)  // amber-900/40

let amberAccent = Color(red: 0.60, green: 0.34, blue: 0.09)  // amber-700
let amberAccentLight = Color(red: 0.60, green: 0.34, blue: 0.09).opacity(0.1)  // amber-700/10

let whiteGlass = Color.white.opacity(0.6)  // bg-white/60 for glassmorphism
let whiteGlassHover = Color.white.opacity(0.8)  // bg-white/80
```

### Typography

```swift
// Font Families
let serifFont = "Crimson Pro"  // For scripture text
let sansFont = "SF Pro Text"   // For UI elements

// Font Sizes
let displayLarge: CGFloat = 32   // For main headings
let displayMedium: CGFloat = 28  // For section titles
let title: CGFloat = 24
let headline: CGFloat = 20
let body: CGFloat = 16
let bodySmall: CGFloat = 14
let caption: CGFloat = 12
let overline: CGFloat = 10

// Line Heights
let leadingRelaxed: CGFloat = 1.625  // 26px from 16px base
let leadingNormal: CGFloat = 1.5
```

### Spacing System

```swift
let spacing2: CGFloat = 8
let spacing3: CGFloat = 12
let spacing4: CGFloat = 16
let spacing6: CGFloat = 24
let spacing8: CGFloat = 32
let spacing12: CGFloat = 48
let spacing16: CGFloat = 64
```

### Border Radius

```swift
let radiusSmall: CGFloat = 12   // rounded-xl
let radiusMedium: CGFloat = 16  // rounded-2xl
let radiusLarge: CGFloat = 24   // rounded-3xl
let radiusFull: CGFloat = 9999  // rounded-full
```

---

## Application Architecture

### State Management

```swift
enum AppState {
    case onboarding
    case input
    case generated
    case clarification
    case reading
    case settings
}

@MainActor
class AppViewModel: ObservableObject {
    // Core State
    @Published var appState: AppState = .input
    @Published var userInput: String = ""
    
    // Modal/Overlay States
    @Published var showClarification: Bool = false
    @Published var showSettings: Bool = false
    @Published var showHistory: Bool = false
    @Published var showScriptureDetail: Bool = false
    @Published var showOnboarding: Bool = false
    
    // Scripture Detail
    @Published var selectedScripture: Scripture?
    
    // Moments/Conversations
    @Published var moments: [Moment] = []
    @Published var currentMomentId: String?
    
    // Onboarding
    @Published var onboardingPreferences: OnboardingPreferences?
    
    init() {
        checkOnboardingStatus()
        loadMockMoments()
    }
}
```

### Data Models

```swift
struct Moment: Identifiable, Codable {
    let id: String
    let title: String
    let preview: String
    let timestamp: Date
    let userInput: String
}

struct Scripture: Identifiable {
    let id = UUID()
    let reference: String
    let verse: String
}

struct OnboardingPreferences: Codable {
    var motivations: [String]
    var focusTopics: [String]
    var bibleExperience: String
    var observeSeasonal: Bool
}

struct Book {
    let name: String
    let testament: Testament
    let category: String
    let chapters: Int
    
    enum Testament {
        case old, new
    }
}

struct ChapterVerse: Identifiable {
    let id = UUID()
    let verse: Int
    let text: String
}
```

---

## Component Hierarchy

```
App (ContentView)
├── OnboardingFlow (full-screen overlay)
├── MainContent (state-based container)
│   ├── InputState
│   │   ├── Full Screen (centered) - when appState == .input && no conversation
│   │   └── Compressed (bottom) - when appState == .generated (chat mode)
│   └── GeneratedExperience (scrollable)
│       ├── UserMessage
│       ├── ReflectionCard
│       ├── ScriptureCard (tappable)
│       ├── PrayerCard
│       └── ActionStepsCard
├── ClarificationOverlay (bottom sheet)
├── ReadingMode (full-screen)
│   ├── BooksListView
│   ├── ChaptersView
│   └── ReadingView
├── SettingsPanel (slide from right)
├── HistoryPanel (slide from left)
└── ScriptureDetailView (full-screen modal)
```

---

## Detailed Component Specifications

### 1. OnboardingFlow

**Purpose**: First-time user setup with 4-step progression

**Layout**: Full-screen overlay with:
- Background gradient + image overlay (opacity 0.4)
- Progress indicator (4 segments)
- Scrollable content area
- Fixed bottom navigation

**Steps**:

**Step 1: Motivation (Multi-select)**
- Question: "What's drawing you here today?"
- 6 options with checkmark animations
- Continue disabled until at least 1 selected

**Step 2: Focus Topics (Multi-select, Grouped)**
- Question: "What's been weighing on your heart?"
- 4 categories with multiple options each:
  - What You're Feeling (8 items)
  - Where You Are in Life (8 items)
  - Changes You're Facing (6 items)
  - Particular Challenges (4 items)
- Scrollable with section headers

**Step 3: Bible Experience (Single-select)**
- Question: "How familiar are you with Scripture?"
- 4 radio-style options
- Only one can be selected

**Step 4: Christian Calendar (Toggle)**
- Question: "Would you like your experience to follow the Christian calendar?"
- Toggle switch for "Observe Seasonal Content"
- Informational text
- Always can proceed (optional)

**Interactions**:
- Slide animations between steps (right to left)
- Scale animation on selection checkmarks
- Back button appears on steps 2-4
- Final step shows "Begin Your Journey" CTA

**Data Persistence**:
```swift
UserDefaults.standard.set(true, forKey: "hasCompletedOnboarding")
let encoder = JSONEncoder()
if let encoded = try? encoder.encode(preferences) {
    UserDefaults.standard.set(encoded, forKey: "onboardingPreferences")
}
```

---

### 2. InputState

**Purpose**: Main input interface that morphs between full-screen centered and bottom-compressed modes

**Two Modes**:

**A. Full-Screen Centered** (`isCompressed: false`)
- Vertical centering of content
- Header with: Menu (left), Waypoint logo (center), BookOpen + Settings (right)
- Large prompt: "What's happening in your life right now?"
- Text input with glassmorphic background
- Send button (disabled when empty)
- Footer link: "Just read scripture"

**B. Bottom-Compressed** (`isCompressed: true`)
- Fixed to bottom of screen
- Single-line input with send button
- 60px height, glassmorphic background
- Stays above safe area

**Animations**:
- Smooth transition between modes using `.transition()` and `.animation()`
- Input field grows/shrinks
- Prompt fades in/out
- Layout shifts from centered to bottom-anchored

---

### 3. GeneratedExperience

**Purpose**: Display AI-generated spiritual guidance in card format

**Layout**: Vertical scroll of cards with spacing

**Cards** (in order):

**A. User Message Card**
- White/70 glass background
- User icon + "You" label
- User's input text
- Small, compact

**B. Reflection Card**
- Title: "In this moment..."
- Empathetic reflection text
- Amber-tinted background

**C. Scripture Card** (Tappable)
- Reference as header (e.g., "Matthew 11:28-30")
- Verse text in serif font
- Subtle arrow icon indicating tappability
- Tap opens ScriptureDetailView

**D. Prayer Card**
- Title: "A prayer for this moment"
- Prayer text in italic serif
- Slightly darker background

**E. Action Steps Card**
- Title: "Ways to move forward"
- Numbered list (1-3 items)
- Each step in its own subtle container

**Styling**:
- All cards: glassmorphic white/60, 16px padding, 16px radius
- Spacing between cards: 16px
- All text: amber color palette

---

### 4. ReadingMode

**Purpose**: Full Bible reading experience with book → chapter → reading flow

**Three Views**:

**A. BooksListView**
- Search bar at top
- Two sections: Old Testament, New Testament
- Each book shows: Name, Category, ChevronRight
- Tappable cards with hover effects

**B. ChaptersView**
- Back button to books
- Book name as title
- Info card with description
- 5-column grid of chapter numbers
- Tappable numbers with hover effect (amber background on hover)

**C. ReadingView**
- Hero image header (225px height)
  - Book name + chapter as overlay text
  - Back button (circular, glass background)
- Scrollable verse content
  - Verse number on left (small, amber/40)
  - Verse text on right (serif font)
- Bottom toolbar with 4 icons:
  - Font
  - Highlight  
  - Notes
  - Save

**Navigation Flow**:
```
BooksListView 
    → tap book → ChaptersView 
    → tap chapter → ReadingView
    → back → ChaptersView
    → back → BooksListView
```

**Data**:
- Static list of Bible books with metadata
- Mock API response for chapter content
- In production: integrate with Bible API

---

### 5. SettingsPanel

**Purpose**: App settings and preferences

**Layout**: Slide in from right
- Semi-transparent backdrop
- White panel covering 85% of screen width
- Close button (X) top-right
- Scrollable content

**Settings Sections**:
- Profile (if applicable)
- Appearance (Light/Dark/Auto)
- Notifications
- Bible Translation
- Prayer Reminders
- About / Help
- Sign Out / Delete Account

---

### 6. HistoryPanel

**Purpose**: View past spiritual moments/conversations

**Layout**: Slide in from left
- Title: "Your Waypoints"
- New Waypoint button at top
- Grouped list by date:
  - "Today"
  - "Yesterday"
  - "This Week"
  - Older dates
- Each moment shows:
  - Title
  - Preview text (truncated)
  - Time
  - Selection indicator if current

**Interactions**:
- Tap moment → loads that conversation
- Active moment highlighted
- New Waypoint → clears state, goes to input

---

### 7. ScriptureDetailView

**Purpose**: Full-screen scripture reading with context verses

**Layout**:
- Back button (X) top-left
- Scripture reference as title
- Main verse highlighted/emphasized
- Context verses above and below (lighter text)
- "Help me understand this" button at bottom

**Styling**:
- Large serif font for main verse
- Smaller serif for context
- Warm amber background
- Generous padding and line height

---

### 8. ClarificationOverlay

**Purpose**: Bottom sheet asking for clarification on user input

**Layout**: Bottom sheet sliding up
- Semi-transparent backdrop
- Rounded top corners (24px)
- Question: "To offer the best guidance, could you share a bit more?"
- 3-4 multiple choice options
- Dismiss button or tap backdrop

**Example Questions**:
- "Is this feeling new or ongoing?"
- "Are you seeking comfort, guidance, or both?"
- "Would you like practical steps or deeper reflection?"

---

## Animation Specifications

### Transitions

```swift
// View state transitions
.transition(.asymmetric(
    insertion: .move(edge: .trailing).combined(with: .opacity),
    removal: .move(edge: .leading).combined(with: .opacity)
))
.animation(.easeInOut(duration: 0.3), value: appState)

// Modal presentations
.transition(.move(edge: .bottom))
.animation(.spring(response: 0.4, dampingFraction: 0.8), value: showModal)

// Panel slides
// Settings: from trailing edge
// History: from leading edge
.transition(.move(edge: .trailing))
.animation(.spring(response: 0.35, dampingFraction: 0.85), value: showSettings)
```

### Micro-interactions

```swift
// Button press
.scaleEffect(isPressed ? 0.96 : 1.0)
.animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)

// Checkmark selection
.scaleEffect(isSelected ? 1.0 : 0.0)
.animation(.spring(response: 0.4, dampingFraction: 0.7), value: isSelected)

// Input focus
.scaleEffect(isFocused ? 1.02 : 1.0)
.animation(.easeOut(duration: 0.2), value: isFocused)
```

---

## Key Behavioral Patterns

### Input → Generated Flow

1. User types in InputState (full-screen centered)
2. User taps Send
3. **Transition**: Input field animates to bottom-compressed position
4. **Simultaneously**: GeneratedExperience cards fade in from top with stagger
5. User can scroll through cards while input stays fixed at bottom
6. User can continue conversation by typing in bottom input

### Scripture Card → Detail View

1. User taps scripture card in GeneratedExperience
2. Card briefly scales down (0.96) then up (1.0) - haptic feedback
3. ScriptureDetailView presents with fade + slight upward slide
4. Detail view loads context verses
5. Back button dismisses with reverse animation

### Navigation Gestures

- Swipe from left edge → opens HistoryPanel
- Swipe from right edge → opens SettingsPanel (optional, button preferred)
- Pull down on modal → dismisses (if not critical)
- Tap backdrop → dismisses overlays

---

## State Persistence

### UserDefaults Keys

```swift
// Onboarding
"hasCompletedOnboarding" → Bool
"onboardingPreferences" → JSON-encoded OnboardingPreferences

// Current State (optional, for state restoration)
"lastAppState" → String (AppState rawValue)
"currentMomentId" → String?

// Settings
"bibleTranslation" → String (e.g., "NIV", "ESV", "KJV")
"observeSeasonal" → Bool
"notificationsEnabled" → Bool
```

### Moments Storage

Use CoreData or SwiftData for conversation history:

```swift
@Model
class StoredMoment {
    @Attribute(.unique) var id: String
    var title: String
    var preview: String
    var timestamp: Date
    var userInput: String
    var generatedContent: String? // Full response data
    
    init(id: String, title: String, preview: String, timestamp: Date, userInput: String) {
        self.id = id
        self.title = title
        self.preview = preview
        self.timestamp = timestamp
        self.userInput = userInput
    }
}
```

---

## iOS-Specific Considerations

### Safe Area

- All full-screen views must respect safe area (notch, home indicator)
- Bottom input field should sit above home indicator with padding
- Use `.safeAreaInset()` for input field in chat mode

### Keyboard Handling

```swift
@FocusState private var isInputFocused: Bool

// Input field
TextField("", text: $input)
    .focused($isInputFocused)
    .onSubmit {
        handleSubmit()
    }

// Dismiss keyboard on scroll
ScrollView {
    // content
}
.onTapGesture {
    isInputFocused = false
}
```

### Background Image

Use `AsyncImage` or pre-loaded assets:
```swift
AsyncImage(url: URL(string: imageURL)) { image in
    image
        .resizable()
        .aspectRatio(contentMode: .fill)
} placeholder: {
    Color.gray.opacity(0.2)
}
.frame(maxWidth: .infinity, maxHeight: .infinity)
.opacity(0.4)
```

### Glassmorphism

```swift
// Glass background effect
.background(
    .ultraThinMaterial,
    in: RoundedRectangle(cornerRadius: 16)
)
.overlay(
    RoundedRectangle(cornerRadius: 16)
        .strokeBorder(Color.white.opacity(0.3), lineWidth: 1)
)
```

---

## API Integration Points

### Bible API

For production, integrate with:
- API.bible
- ESV API
- Bible Gateway API

```swift
struct BibleAPIService {
    func fetchChapter(book: String, chapter: Int) async throws -> [ChapterVerse] {
        // Implementation
    }
    
    func fetchVerse(reference: String) async throws -> Scripture {
        // Implementation
    }
    
    func searchScripture(query: String) async throws -> [SearchResult] {
        // Implementation
    }
}
```

### AI Service (Future)

For generating spiritual guidance:

```swift
struct GuidanceAPIService {
    func generateGuidance(userInput: String, preferences: OnboardingPreferences) async throws -> GeneratedGuidance {
        // Call to OpenAI, Anthropic, or custom backend
    }
}

struct GeneratedGuidance: Codable {
    let reflection: String
    let scripture: Scripture
    let prayer: String
    let actionSteps: [String]
}
```

---

## Accessibility

### VoiceOver Support

```swift
// All interactive elements must have labels
Button(action: {}) {
    Image(systemName: "book")
}
.accessibilityLabel("Open Bible reader")

// Card content
VStack {
    Text("Reflection")
    Text(reflectionText)
}
.accessibilityElement(children: .combine)
.accessibilityLabel("Reflection: \(reflectionText)")
```

### Dynamic Type

```swift
Text("Scripture")
    .font(.system(.body, design: .serif))
    .dynamicTypeSize(.xSmall ... .xxxLarge)
```

### Color Contrast

All text must meet WCAG AA standards:
- Primary text (amber-950/90) on light backgrounds: ✓
- Secondary text (amber-900/60) on light backgrounds: ✓
- White text on amber-700 buttons: ✓

---

## Testing Checklist

### State Transitions
- [ ] Onboarding → Input
- [ ] Input (full) → Generated (with compressed input)
- [ ] Generated → Reading Mode
- [ ] Reading Mode → Books → Chapters → Reading View
- [ ] Any state → Settings panel
- [ ] Any state → History panel

### Edge Cases
- [ ] Empty input (button disabled)
- [ ] Very long user input (scrollable)
- [ ] No moments in history
- [ ] First-time user (onboarding appears)
- [ ] Returning user (onboarding skipped)
- [ ] Keyboard covering input
- [ ] Rotation (if supporting landscape)
- [ ] Dark mode (if implementing)

### Persistence
- [ ] Onboarding preferences saved
- [ ] Moments persist across app launches
- [ ] Settings persist
- [ ] Current conversation state restored

---

## File Structure

```
BibleWaypoint/
├── App/
│   ├── BibleWaypointApp.swift
│   └── ContentView.swift
├── Models/
│   ├── AppState.swift
│   ├── Moment.swift
│   ├── Scripture.swift
│   ├── OnboardingPreferences.swift
│   └── Book.swift
├── ViewModels/
│   ├── AppViewModel.swift
│   ├── OnboardingViewModel.swift
│   └── ReadingModeViewModel.swift
├── Views/
│   ├── Onboarding/
│   │   ├── OnboardingFlowView.swift
│   │   ├── MotivationStepView.swift
│   │   ├── FocusTopicsStepView.swift
│   │   ├── BibleExperienceStepView.swift
│   │   └── SeasonalToggleStepView.swift
│   ├── Input/
│   │   ├── InputStateView.swift
│   │   └── InputFieldView.swift
│   ├── Generated/
│   │   ├── GeneratedExperienceView.swift
│   │   ├── ReflectionCard.swift
│   │   ├── ScriptureCard.swift
│   │   ├── PrayerCard.swift
│   │   └── ActionStepsCard.swift
│   ├── Reading/
│   │   ├── ReadingModeView.swift
│   │   ├── BooksListView.swift
│   │   ├── ChaptersView.swift
│   │   └── ReadingView.swift
│   ├── Panels/
│   │   ├── SettingsPanelView.swift
│   │   ├── HistoryPanelView.swift
│   │   ├── ScriptureDetailView.swift
│   │   └── ClarificationOverlayView.swift
│   └── Components/
│       ├── GlassCard.swift
│       ├── SelectableOption.swift
│       ├── ProgressIndicator.swift
│       └── BackgroundImageView.swift
├── Services/
│   ├── BibleAPIService.swift
│   ├── GuidanceAPIService.swift
│   └── PersistenceService.swift
├── Utilities/
│   ├── Constants.swift
│   ├── Extensions.swift
│   └── Helpers.swift
└── Resources/
    ├── Assets.xcassets
    └── Fonts/
```

---

## Critical Implementation Notes

1. **Single Source of Truth**: All state lives in `AppViewModel`. Views are stateless presenters.

2. **No Navigation Stack**: Use `@State` and conditional views, not `NavigationStack`. The entire UI is one screen that morphs.

3. **Animations are Essential**: This app's magic is in smooth transitions. Don't skip animation implementation.

4. **Mock Data First**: Build with mock data, then connect APIs later. All components should work with static/mock content.

5. **Glassmorphism**: The `.ultraThinMaterial` background style is crucial for the aesthetic. Test on real devices.

6. **Input Field Transition**: The most complex animation is InputState going from centered to bottom-compressed. Use `matchedGeometryEffect` if needed.

7. **Safe Area Handling**: Test on all iPhone models, especially with Dynamic Island and home indicator.

8. **Persistence**: Don't overcomplicate. UserDefaults for preferences, CoreData/SwiftData for conversations.

---

## Design References

### Similar iOS Patterns
- **Calm App**: Smooth state transitions, ambient backgrounds
- **Headspace**: Card-based content, spiritual tone
- **Apple Music (Now Playing)**: Expanding/collapsing UI
- **ChatGPT iOS**: Input field that moves from center to bottom

### Key Differences from Web Version
- Use native iOS components (no custom recreations of SwiftUI built-ins)
- Replace `lucide-react` icons with SF Symbols where possible
- Use `.ultraThinMaterial` instead of CSS backdrop-filter
- Native gestures (swipe to go back, pull to dismiss)
- Haptic feedback on interactions

---

## Version 1.0 MVP Scope

**Must Have:**
- ✅ Onboarding flow (all 4 steps)
- ✅ Input state (full + compressed modes)
- ✅ Generated experience (all cards)
- ✅ Reading mode (books → chapters → reading)
- ✅ Settings panel (basic)
- ✅ History panel (basic)
- ✅ Local persistence (UserDefaults + CoreData)

**Nice to Have (v1.1+):**
- Scripture search
- Cross-references in reading view
- Highlighting and notes
- Share scripture
- Daily notifications
- Dark mode
- iPad support

**Future (v2.0+):**
- Backend API integration
- User accounts
- Sync across devices
- Community features
- Audio prayers
- Guided meditations

---

## Questions to Clarify Before Building

1. **Target iOS Version**: iOS 16+ (for SwiftUI 4.0) or iOS 17+ (for SwiftData)?
2. **iPad Support**: iPhone-only or universal?
3. **Orientation**: Portrait-only or support landscape?
4. **Backend**: Mock data only or integrate with real APIs?
5. **Authentication**: No accounts (local-only) or user accounts?
6. **Bible Translation**: Single translation or user-selectable?
7. **Monetization**: Free, one-time purchase, or subscription?

---

This guide provides everything needed to accurately translate the React/TypeScript web app into a native Swift/SwiftUI iOS application while maintaining