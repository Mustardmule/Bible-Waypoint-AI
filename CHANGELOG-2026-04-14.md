# Bible Waypoint — Feature Updates · April 14, 2026

---

## 1. Seasonal Card

A new `MomentCard.seasonal` case surfaces automatically inside the Moment Deck whenever the current month has a defined seasonal event (Advent, Lent, Easter, etc.). No user toggle is needed.

**What changed**
- `MomentCard` enum gains `.seasonal(SeasonalCard)` with matching `id`, `typeLabel`, `sfSymbol` (`leaf`), `title`, `body`, and `scriptureRef` computed properties.
- `MomentDeckCurator` inserts the seasonal card in slot 2 (after Gospel, before Scripture) when `AmbientContent.seasonalCard(for:month)` returns a result.
- `DeckSeasonalDetailView` renders the card's title, subtitle, a KJV scripture passage, and a green leaf badge showing the scripture reference.
- `MomentCardView` applies a distinct soft-green gradient, shadow, and accent color to visually separate seasonal cards from other types.
- `DeckSeasonalPayload` + `FavoriteKind.deckSeasonal` added so seasonal cards can be saved to Favorites and reopened via deep-link.
- Onboarding no longer shows a "Observe Seasonal Content" toggle — seasonal content is always on.

---

## 2. Reading Tracker

A full-year reading streak tracker accessible from the main header.

**What changed**
- **`ReadingTrackerViewModel`** — `@Observable` view-model that persists completed reading dates as ISO-8601 strings in `UserDefaults`. Computes current streak, longest streak, year total, and a 12-month grid of `MonthGrid`/`DayCell` values. Exposes `markToday()`, `logTodayIfNeeded()`, and `resetAllDates()`.
- **`ReadingTrackerView`** — Full-screen sheet with a flame streak header, "Mark today" toggle button, scrollable 12-month calendar grid (Sunday-first, today highlighted, future dates dimmed), and a year total summary.
- **`WaypointHeader`** — A calendar icon (`calendar`) is added to the left cluster alongside the existing Favorites heart. Tapping it opens the Reading Tracker sheet.
- **`LiquidRootView`** — Owns a `@State var tracker: ReadingTrackerViewModel` and wires the `showReadingTracker` sheet binding.
- **`SettingsSheetView`** — New "Reading Tracker" settings section with a destructive "Reset reading history" button (confirmation alert required).

---

## 3. Ambient Audio Player

Background cinematic music for the Gospel novel-mode experience.

**What changed**
- **`AmbientAudioPlayer`** — `@Observable` `AVAudioPlayer` wrapper that cycles through four MP3 tracks (`ambient_cinematic`, `ambient_background`, `ambient_1`, `ambient_relax`). Supports slow fade-in (3.5 s) and gentle fade-out (2.5 s). Mute state persists via `UserDefaults`. Conforms to `AVAudioPlayerDelegate` to auto-advance through the playlist.
- Four new audio assets added under `ContentAssets/Audio/`.

---

## 4. Staged Loading UX

The loading screen now mirrors actual pipeline phases with live copy updates.

**What changed**
- `GenerationStage` gains a `loadingStatusLine: String` computed property:
  - `.understanding` → *"Understanding what you're going through…"*
  - `.retrieving` → *"Finding scripture that fits…"*
  - `.composing` → *"Preparing your moment…"*
- `GenerationGateView` accepts a `stage: GenerationStage` parameter and animates text transitions with `.contentTransition(.opacity)` (0.35 s ease-in-out).
- `ExperienceComposer.composeExperienceV3` accepts an `onStage` async callback invoked at true phase boundaries (`understanding → retrieving → composing`), including the local-fallback path.
- `WaypointSession` passes `onStage` closures that update `liquidState` (inline) or `ambientExperienceSheet` (sheet) in real-time. `AmbientExperienceSheetState.loading` now carries the current `GenerationStage`.

---

## 5. Gospel Story Background Images

Each story in the Gospel Catalogue now cycles through thematically matched background images during dialogue.

**What changed**
- `GospelStory` gains an `imageNames: [String]` property (default `[]`). A memberwise initializer with a default value preserves backward compatibility.
- `NovelModeViewModel` tracks `currentImageIndex` and exposes `currentImageName: String?` that cycles through the array on each turn advance.
- Two haptic generators (`UIImpactFeedbackGenerator(.light)` and `UISelectionFeedbackGenerator`) are pre-warmed in `init` for snappier feedback during navigation.
- All 16 catalogue stories assigned curated image name arrays, e.g.:
  - *Calming the Storm* → `["Lake", "Clouds", "PrayEveningMoonBG", "MistyMountains"]`
  - *Gethsemane* → `["PrayEveningMoonBG", "Forest", "Cross", "Lent"]`
  - *The Prodigal Son* → `["ProdigalSon", "Road", "Ranch", "Sunrise_over_valley"]`
- 25+ new image assets added to `Assets.xcassets` (BarnEvening, Candle_group, Clouds, Cross, Doves, Easter, Family, Forest, Forgiveness, Grief, Healing, Hope, Lake, Lantern, Lent, Misty, MistyMountains, MountainLake, PrayEveningMoonBG, ProdigalSon, Ranch, Road, Rocks, Shepard, Sunrise, Sunrise\_over\_valley, Travel, Waterfall).

---

## 6. Clarification Flow Removed

The single-word clarification gate was removed to simplify the input-to-experience pipeline.

**What changed**
- `ClarificationOverlayView.swift` deleted.
- `WaypointSession` — removed `showClarification`, `clarificationQuestion`, `pendingClarificationInput`, `prepareClarificationQuestion`, `applyClarification`, `skipClarificationDismiss`, and `shouldShowClarification(for:intentResult:)`.
- `GuidanceService` — `generateClarificationQuestion` removed.
- `WaypointPrompts` — `clarificationQuestion()` prompt removed.
- `startExperiencePipeline` no longer has a `skipClarification` parameter (was already always `true` at all call sites).
- `LiquidRootView` clarification overlay removed.

---

## 7. Settings Sheet Redesign

`SettingsSheetView` rebuilt from a plain `Form` into a custom glass-card layout.

**What changed**
- Four named sections: **Experience**, **About You**, **Reading Tracker**, **Notifications**.
- Reusable `SettingsSection`, `SettingsPickerRow`, `SettingsToggleRow` components with icon glyphs, grouped card backgrounds (frosted white), and subtle dividers.
- **Experience** — Tone, Depth, Session Length, Scripture translation, Include Prayer toggle.
- **About You** — Faith Tradition and Scripture Familiarity pickers (moved from onboarding into persistent settings).
- **Reading Tracker** — Reset reading history button (destructive, requires confirmation).
- **Notifications** — Daily Reading Reminder placeholder with "Coming Soon" badge.
- `SettingsSheetView` now accepts `profile: WaypointUserProfile` and `tracker: ReadingTrackerViewModel` parameters.
- Background uses `WaypointTheme.amberBackgroundGradient` instead of the system Form background.

---

## 8. Suggestion Chips Deduplication

Prevents the model from returning four identical chips.

**What changed**
- `GuidanceService.dedupeChipsAndFill(from:)` — keeps first occurrence of each phrase (case-insensitive), pads with `defaultChips` if fewer than 4 unique results remain.
- `SuggestionChipsOutput` `@Guide` descriptions updated to explicitly require each chip to differ from the others.
- `WaypointPrompts.suggestionChips` prompt updated: *"They must be four different phrases — never repeat the same line twice."*

---

## 9. Read Mode Cleanup

Translation picker removed from the Bible book list header.

**What changed**
- `BookListView` no longer accepts a `@Binding var translation` parameter or renders the segmented `Picker`. Translation is now exclusively managed in Settings.
- `ReadModeView` updated to match the simplified `BookListView` signature.

---

## 10. Onboarding — Forced Repro Mode (Dev)

`enterOnboardingIfNeeded` temporarily bypasses the `onboardingCompleted` guard so the full onboarding flow can be tested without a data reset.

> **Note:** Restore the `!profile.onboardingCompleted` check before shipping.
