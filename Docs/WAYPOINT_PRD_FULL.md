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
