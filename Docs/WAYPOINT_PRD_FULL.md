# Bible Waypoint — Product Requirements Document
## Version: V2 (Liquid UX + Apple Intelligence + Cherub Integration)

---

# 0. Purpose

This document defines how Bible Waypoint MUST be built.

This is NOT a traditional mobile app.

Bible Waypoint is a single adaptive spiritual interface that dynamically generates experiences based on user intent, powered by:
- Apple Foundation Models (Apple Intelligence)
- Structured local content
- Deterministic + AI hybrid architecture

---

# 1. Product Vision

The user does not navigate the app.  
The app reshapes itself around the user.

---

# 2. UX Model — Liquid Interface

enum AppState {
    case onboarding(OnboardingState)
    case idle
    case listening
    case generating
    case experience(ExperienceModel)
}

DO NOT BUILD:
- Tab bars
- Dashboards
- Multi-screen navigation
- Chat UI

---

# 3. System Architecture

User Input
→ Intent Planning
→ AI Refinement
→ Content Retrieval
→ Experience Composition
→ UI Rendering

---

# 4. AI System

MUST USE:
- Apple Foundation Models
- On-device inference

AI can:
- Interpret intent
- Generate reflections
- Generate contextual prayers

AI CANNOT:
- Generate scripture
- Replace content system

---

# 5. Content System

Use:
ContentAssets/
- Scripture
- Seeders
- Images

All content is local.

---

# 6. Cherub Integration

Reuse:
- Query planner
- Intent refinement
- Retrieval engine
- Mood router

Key change:
Chat → Unified experience

---

# 7. Experience Model

struct ExperienceModel {
    var blocks: [ExperienceBlock]
}

enum ExperienceBlock {
    case verse
    case prayer
    case story
    case reflection
    case audio
}

---

# 8. Experience Composer

Determines:
- Order
- Tone
- Priority

---

# 9. UI Rules

- Dynamic only
- No static layouts
- Minimal UI

---

# 10. Input

Supports:
- Text
- Voice

---

# 11. Onboarding

State-based, inside main UI.

Steps:
1. Motivation
2. Topics
3. Bible Experience
4. Faith Tradition

Output:
UserProfile

---

# 12. Read Mode

ONLY traditional screen allowed.

---

# 13. Settings

Reuse existing.

---

# 14. Safety

Check crisis keywords first.

---

# 15. Retrieval

- Local only
- Mood-based ranking

---

# 16. Example Flow

"I feel anxious"
→ Intent
→ Content
→ Experience
→ Render

---

# 17. Must NOT Build

- Tabs
- Navigation stacks
- Feature pages

---

# 18. Must Build

- Intent engine
- AI integration
- Experience composer
- Dynamic renderer

---

# 19. Success

- No navigation
- Adaptive UI
- Personalized output

---

# 20. Final Directive

Build a single adaptive interface using Apple Foundation Models and local content.

---

# END
# UPDATES
## Personalization & Adaptive Experience System (Core Requirement)

### Principle

Bible Waypoint must not behave like a static content generator.

It must function as a **responsive spiritual companion** that adapts each experience based on who the user is, what they’re going through, and how they engage over time.

Onboarding, settings, and user input are not for storage—they are **active inputs into a personalization system** that shapes every generated experience.

---

## System Overview

Every experience must be generated using three inputs:

1. **User Profile** (onboarding + settings)
2. **Session Context** (current user input or selected chip)
3. **System Inference** (detected intent + emotional state)

Before generating any reflection, scripture, or prayer, the system must construct a **Context Object**.

---

## Context Object (Required)

```json
{
  "motivation": "string",
  "emotional_state": "string",
  "scripture_familiarity": "string",
  "tone_preference": "string",
  "experience_depth": "string",
  "seasonal_preference": "boolean",
  "user_input": "string",
  "inferred_intent": "string"
}
```

This object is required for all generation flows and must directly influence output.

---

## Onboarding Data Usage (Mandatory)

Onboarding data must actively shape the experience from the first session.

The system must use onboarding inputs to influence:

* Reflection tone
* Scripture selection
* Prayer style
* Suggested action steps

### Examples

* If motivation = **"peace and comfort"**
  → use calming tone, reassuring language, comforting scripture

* If motivation = **"understand Scripture"**
  → use teaching tone, include explanation and context

* If familiarity = **beginner**
  → simplify language, explain references

* If familiarity = **advanced**
  → increase depth, reduce simplification

Onboarding must feel like the beginning of a guided experience—not a form.

---

## User Profile Model

Create a lightweight, evolving user profile:

```json
{
  "onboarding_inputs": {},
  "settings": {},
  "inferred_preferences": {},
  "last_updated": "timestamp"
}
```

Requirements:

* Profile must be editable and updatable
* Future behavior and interactions should refine this profile
* The system must not permanently lock to onboarding answers

---

## Intent Detection (Lightweight)

The system must classify user input into a structured intent before generation.

Examples:

* anxiety
* grief
* purpose
* gratitude
* guidance
* doubt

This classification does not require heavy ML. A rule-based or keyword-assisted system is sufficient.

---

## Scripture Selection Logic (Required)

Scripture must NOT be randomly selected.

Selection must be based on:

* inferred intent
* onboarding motivation
* emotional context

### Flow

1. Classify user input → determine intent
2. Combine with onboarding motivation
3. Query scripture dataset using tags

### Example

Input: "I feel overwhelmed"
Motivation: "peace"

→ prioritize verses tagged:
[peace, anxiety, rest, trust]

---

## Reflection Generation Rules

Reflections must feel aware and personalized.

### Requirements:

* Must reference the user’s input directly
* Must align tone with onboarding motivation
* Must adjust depth based on familiarity
* Must not feel generic or reusable across users

### Example

Bad:
"God is with you in difficult times."

Good:
"You mentioned feeling overwhelmed. Scripture often meets us in that exact place..."

---

## Prayer Generation Rules

* Tone must match both reflection and onboarding motivation
* Should feel specific, not templated
* Must reflect the user’s situation and emotional state

---

## Clarification Logic (Replace Randomness)

Clarification prompts must NOT be random.

Trigger only when:

* user input is vague
* intent confidence is low

### Example

"I want to understand better—are you feeling overwhelmed, discouraged, or something else?"

---

## Generation State (UX Requirement)

The system must feel alive during generation.

### Requirements:

* Show a visible loading state
* Indicate progress with meaningful steps:

Examples:

* "Understanding your situation..."
* "Finding relevant scripture..."
* "Preparing your reflection..."

Do not reuse the idle screen as the loading state.

---

## Settings Integration (Required)

Settings must directly influence generation:

* **Tone** → modifies language style of reflection and prayer
* **Experience Depth** → controls length and complexity
* **Include Prayer** → toggles prayer generation
* **Translation** → affects scripture display (already implemented)

---

## Behavioral Evolution (Future-Ready)

The system should be designed to evolve beyond onboarding:

* Track interaction patterns
* Adjust recommendations over time
* Refine inferred preferences

This is not required for v1, but the architecture must support it.

---

## Guardrails

* Keep onboarding short and high-value
* Only collect inputs that improve personalization
* Avoid overfitting to a single answer
* Allow users to update preferences later
* Personalization must feel helpful, not invasive

---

## Core Directive

Every experience must be generated using a constructed context object that merges onboarding data, user input, and settings.

This context must actively influence:

* scripture selection
* tone
* reflection content
* prayer generation
* suggested next steps

Without this, the experience will feel static.
