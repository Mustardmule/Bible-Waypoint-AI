//
//  LiquidRootView.swift
//

import SwiftUI
import SwiftData

struct LiquidRootView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var prefRows: [UserPreferences]
    @Query private var profileRows: [WaypointUserProfile]
    @Query(sort: \MomentRecord.createdAt, order: .reverse) private var moments: [MomentRecord]
    @Query(sort: \FavoriteItem.createdAt, order: .reverse) private var favoriteItems: [FavoriteItem]

    @StateObject private var speech = SpeechCaptureService()
    @State private var session = WaypointSession()
    @State private var composerText = ""
    @State private var scriptureDeepLink: (bookName: String, chapter: Int)?
    @State private var speechErrorAlert: String?
    /// Hero info for the deck card currently expanded in-place (nil = none).
    @State private var expandedDeckHero: DeckCardHeroInfo? = nil
    /// Saved deck / prayer / scripture card opened from Favorites (not necessarily on the current deck).
    @State private var favoriteMomentCard: MomentCard?
    /// When non-nil, Read opens here (e.g. from a favorited chapter).
    @State private var readModeOpenAt: (bookName: String, chapter: Int)?

    @Namespace private var deckHeroNamespace

    var body: some View {
        @Bindable var session = session
        return mainColumn
            .background {
                BackgroundLayer()
            }
            .overlay {
                if session.showClarification {
                    ClarificationOverlayView(
                        question: session.clarificationQuestion,
                        onContinue: { detail in
                            guard let p = prefRows.first else { return }
                            session.applyClarification(
                                additionalText: detail,
                                profile: profileRows.first,
                                preferences: p,
                                modelContext: modelContext,
                                lastMoment: moments.first,
                                momentCount: moments.count
                            )
                        },
                        onDismiss: { session.skipClarificationDismiss() }
                    )
                    .transition(.opacity)
                }
            }
        .sheet(isPresented: $session.showFavorites) {
            FavoritesSheetView(
                onSelect: { handleFavoriteDestination($0) },
                onClose: { session.showFavorites = false }
            )
        }
        .sheet(isPresented: $session.showSettings) {
            if let p = prefRows.first {
                SettingsSheetView(preferences: p, onClose: { session.showSettings = false })
            }
        }
        .sheet(isPresented: Binding(
            get: { session.ambientExperienceSheet != nil },
            set: { if !$0 { session.dismissAmbientExperienceSheet() } }
        )) {
            ambientExperienceSheetContent
        }
        .fullScreenCover(isPresented: $session.showReadMode) {
            if let p = prefRows.first {
                ReadModeView(isPresented: $session.showReadMode, preferences: p, openAt: readModeOpenAt)
                    .id(readModeOpenAt.map { "\($0.bookName)-\($0.chapter)" } ?? "browse")
            } else {
                ProgressView("Loading…")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(WaypointTheme.amberBackgroundGradient)
            }
        }
        .onChange(of: session.showReadMode) { _, isShowing in
            if !isShowing { readModeOpenAt = nil }
        }
        .alert("You’re not alone", isPresented: $session.showCrisisAlert) {
            Button("Call or Text 988") {
                if let url = URL(string: "tel://988") {
                    UIApplication.shared.open(url)
                }
            }
            Button("OK", role: .cancel) {}
        } message: {
            Text("If you’re in crisis, please reach out. Call or text 988 (Suicide & Crisis Lifeline) anytime, 24/7. This app is not a substitute for professional help.")
        }
        .fullScreenCover(isPresented: Binding(
            get: { scriptureDeepLink != nil },
            set: { if !$0 { scriptureDeepLink = nil } }
        )) {
            if let p = prefRows.first, let target = scriptureDeepLink {
                ReadModeView(
                    isPresented: Binding(
                        get: { scriptureDeepLink != nil },
                        set: { if !$0 { scriptureDeepLink = nil } }
                    ),
                    preferences: p,
                    openAt: target
                )
            }
        }
        // Novel Mode — gospel story full screen (item-based so content always receives the story)
        .fullScreenCover(item: $session.activeGospelStory) { story in
            NovelModeView(
                story: story,
                onClose: { session.activeGospelStory = nil },
                onReflectionPrompt: { prompt in
                    session.activeGospelStory = nil
                    guard let p = prefRows.first else { return }
                    session.submit(
                        rawInput: prompt,
                        profile: profileRows.first,
                        preferences: p,
                        modelContext: modelContext,
                        lastMoment: moments.first,
                        momentCount: moments.count,
                        skipClarification: true
                    )
                }
            )
        }
        .sheet(item: $favoriteMomentCard) { card in
            NavigationStack {
                ScrollView {
                    MomentCardDetailScrollContent(card: card) { ref in
                        if let p = ScriptureBookChapterParser.parse(ref) {
                            scriptureDeepLink = p
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, WaypointTheme.Spacing.s6)
                    .padding(.vertical, WaypointTheme.Spacing.s4)
                }
                .frame(maxWidth: .infinity)
                .background(WaypointTheme.amberBackgroundGradient.ignoresSafeArea())
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Done") { favoriteMomentCard = nil }
                    }
                }
                .navigationDestination(for: StoryCard.self) { story in
                    storyPushDestination(story: story)
                }
            }
        }
        .task {
            seedIfNeeded()
            enterOnboardingIfNeeded()
        }
        .onChange(of: profileRows.count) { _, _ in
            enterOnboardingIfNeeded()
        }
        .onAppear {
            enterOnboardingIfNeeded()
        }
        .onChange(of: session.liquidState) { _, new in
            if case .idle = new {
                Task {
                    await loadHomeIfIdle()
                }
            }
        }
        .task(id: profileRows.first?.onboardingCompleted) {
            if profileRows.first?.onboardingCompleted == true {
                await loadHomeIfIdle()
            }
        }
        .onChange(of: speech.isListening) { _, listening in
            if listening {
                if case .idle = session.liquidState {
                    session.liquidState = .listening
                }
            } else if case .listening = session.liquidState {
                session.liquidState = .idle
            }
        }
        .onChange(of: speech.transcript) { _, new in
            if speech.isListening {
                composerText = new
            }
        }
        .onChange(of: speech.lastError) { _, msg in
            if let msg {
                speechErrorAlert = msg
            }
        }
        .alert("Voice input", isPresented: Binding(
            get: { speechErrorAlert != nil },
            set: { if !$0 { speechErrorAlert = nil } }
        )) {
            Button("OK", role: .cancel) { speechErrorAlert = nil }
        } message: {
            Text(speechErrorAlert ?? "")
        }
    }

    @ViewBuilder
    private var ambientExperienceSheetContent: some View {
        NavigationStack {
            Group {
                if let state = session.ambientExperienceSheet {
                    switch state {
                    case .loading(let stage):
                        VStack(spacing: WaypointTheme.Spacing.s6) {
                            Spacer(minLength: 0)
                            ProgressView()
                                .tint(WaypointTheme.sendButton)
                                .scaleEffect(1.15)
                            Text(stage.loadingStatusLine)
                                .font(.body.weight(.medium))
                                .foregroundStyle(WaypointTheme.textSecondary)
                                .multilineTextAlignment(.center)
                                .contentTransition(.opacity)
                                .animation(.easeInOut(duration: 0.35), value: stage)
                            Spacer(minLength: 0)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(.horizontal, WaypointTheme.Spacing.s6)
                    case .ready(let model):
                        ScrollView {
                            ExperienceSurfaceView(
                                model: model,
                                onScriptureTap: {
                                    if let parsed = ScriptureBookChapterParser.parse(model.scriptureReference) {
                                        scriptureDeepLink = parsed
                                    }
                                },
                                onSaveFavorite: { toggleExperienceFavorite(model) },
                                isFavorite: isExperienceFavorite(model)
                            )
                        }
                        .scrollIndicators(.hidden)
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background { BackgroundLayer() }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.ultraThinMaterial, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") {
                        session.dismissAmbientExperienceSheet()
                    }
                }
            }
        }
    }

    private func voiceToggle() {
        if speech.isListening {
            speech.stopListening()
            let t = speech.transcript.trimmingCharacters(in: .whitespacesAndNewlines)
            if !t.isEmpty {
                composerText = t
            }
        } else {
            Task {
                await speech.startListening()
            }
        }
    }

    @ViewBuilder
    private var mainColumn: some View {
        VStack(spacing: 0) {
            if !isOnboarding && !isExperienceSurface {
                WaypointHeader(
                    onMenu: { session.showFavorites = true },
                    onRead: {
                        readModeOpenAt = nil
                        session.showReadMode = true
                    },
                    onSettings: { session.showSettings = true }
                )
            }

            switch session.liquidState {
            case .idle, .listening:
                idleColumn(preludePrompt: nil)
            case .homePrelude(_, let prompt):
                idleColumn(preludePrompt: prompt)
            case .acknowledging:
                GenerationGateView(stage: .understanding)
            case .generating(let stage):
                GenerationGateView(stage: stage)
            case .experience(let model):
                NavigationStack {
                    ScrollView {
                        ExperienceSurfaceView(
                            model: model,
                            onScriptureTap: {
                                if let parsed = ScriptureBookChapterParser.parse(model.scriptureReference) {
                                    scriptureDeepLink = parsed
                                }
                            },
                            onSaveFavorite: { toggleExperienceFavorite(model) },
                            isFavorite: isExperienceFavorite(model)
                        )
                    }
                    .scrollIndicators(.hidden)
                    .scrollDismissesKeyboard(.interactively)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    .background { BackgroundLayer() }
                    .navigationTitle("Your moment")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbarBackground(.ultraThinMaterial, for: .navigationBar)
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Close") {
                                speech.stopListening()
                                composerText = ""
                                session.resetToIdle()
                            }
                        }
                    }
                    .safeAreaInset(edge: .bottom, spacing: 0) {
                        experienceComposerBar
                    }
                }
            case .onboarding(let step):
                if let profile = profileRows.first {
                    OnboardingFlowView(
                        profile: profile,
                        stepIndex: step,
                        onStepChange: { session.liquidState = .onboarding(step: $0) },
                        onComplete: {
                            session.liquidState = .idle
                        }
                    )
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ProgressView()
                        .tint(WaypointTheme.sendButton)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func idleColumn(preludePrompt: String?) -> some View {
        // ZStack co-locates the deck with the hero overlay so `matchedGeometryEffect` shares
        // a coordinate space with the carousel (overlay on the root chain was often invisible).
        ZStack(alignment: .top) {
            ScrollView {
                VStack(spacing: WaypointTheme.Spacing.s6) {
                    // Moment deck carousel
                    if !session.momentCards.isEmpty || session.isLoadingHomeContent {
                        MomentDeckView(
                            greeting: greetingText,
                            subtitle: session.isLoadingHomeContent
                                ? "Preparing your moments…"
                                : "Here are your moments for now",
                            cards: session.momentCards,
                            onOpenGospel: { story in
                                session.activeGospelStory = story
                            },
                            favoriteIds: favoriteDedupeKeys,
                            onToggleFavorite: { card in
                                try? FavoriteActions.toggleDeckCard(card, context: modelContext)
                            },
                            heroNamespace: deckHeroNamespace,
                            expandedHero: $expandedDeckHero
                        )
                        .padding(.top, WaypointTheme.Spacing.s4)
                    }

                    IdleInputView(
                        isCompressed: false,
                        text: $composerText,
                        suggestions: session.suggestionChips,
                        headlineTitle: session.momentCards.isEmpty ? session.homeOpeningTitle : "Share what you're going through",
                        subtitle: session.momentCards.isEmpty ? session.homeSubtitle : "Or type freely below",
                        isLoadingHome: session.isLoadingHomeContent && session.momentCards.isEmpty,
                        preludePrompt: preludePrompt,
                        voiceListening: speech.isListening,
                        ambientCards: [],
                        useHomeDeckBottomCTA: !session.momentCards.isEmpty,
                        onVoiceMicTap: voiceToggle,
                        onSubmit: { submitFromIdle(prelude: preludePrompt) },
                        onChip: { chip in
                            guard let p = prefRows.first else { return }
                            session.submit(
                                rawInput: chip,
                                profile: profileRows.first,
                                preferences: p,
                                modelContext: modelContext,
                                lastMoment: moments.first,
                                momentCount: moments.count,
                                skipClarification: true
                            )
                            composerText = ""
                        },
                        onAmbientCard: nil,
                        onJustRead: {
                            readModeOpenAt = nil
                            session.showReadMode = true
                        }
                    )
                }
                .padding(.bottom, 28)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
            .scrollDisabled(expandedDeckHero != nil)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)

            if let hero = expandedDeckHero {
                deckExpandedOverlay(hero: hero)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    .zIndex(20)
                    // Outer container must not fade — only inner views control their own transitions.
                    .transition(.identity)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    private var favoriteDedupeKeys: Set<String> {
        Set(favoriteItems.map(\.dedupeKey))
    }

    private func isExperienceFavorite(_ model: ExperienceModel) -> Bool {
        favoriteItems.contains { $0.dedupeKey == model.favoriteDedupeKey() }
    }

    private func toggleExperienceFavorite(_ model: ExperienceModel) {
        try? FavoriteActions.toggleExperience(model, context: modelContext)
    }

    private func handleFavoriteDestination(_ dest: FavoriteDestination) {
        session.showFavorites = false
        switch dest {
        case .gospel(let s):
            session.activeGospelStory = s
        case .deckCard(let card):
            switch card {
            case .gospel(let s):
                session.activeGospelStory = s
            default:
                favoriteMomentCard = card
            }
        case .experience(let model):
            session.liquidState = .experience(model)
        case .readScripture(let bookName, let chapter):
            readModeOpenAt = (bookName, chapter)
            session.showReadMode = true
        }
    }

    private var greetingText: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12:  return "Good morning"
        case 12..<17: return "Good afternoon"
        default:      return "Good evening"
        }
    }

    private var experienceComposerBar: some View {
        IdleInputView(
            isCompressed: true,
            text: $composerText,
            suggestions: session.suggestionChips,
            headlineTitle: session.homeOpeningTitle,
            subtitle: session.homeSubtitle,
            isLoadingHome: false,
            preludePrompt: nil,
            voiceListening: speech.isListening,
            onVoiceMicTap: voiceToggle,
            onSubmit: { submitFromComposer() },
            onChip: { _ in },
            onAmbientCard: nil,
            onJustRead: {
                readModeOpenAt = nil
                session.showReadMode = true
            }
        )
        .padding(.horizontal, WaypointTheme.Spacing.s6)
        .padding(.top, 6)
        .padding(.bottom, WaypointTheme.Spacing.s3 + 2)
        .background {
            Rectangle()
                .fill(.regularMaterial)
                .ignoresSafeArea(edges: .bottom)
        }
    }

    private func submitFromIdle(prelude: String?) {
        speech.stopListening()
        guard let p = prefRows.first else { return }
        if prelude != nil {
            session.continueFromPrelude(
                rawInput: composerText,
                profile: profileRows.first,
                preferences: p,
                modelContext: modelContext,
                lastMoment: moments.first,
                momentCount: moments.count
            )
            composerText = ""
            return
        }
        session.submit(
            rawInput: composerText,
            profile: profileRows.first,
            preferences: p,
            modelContext: modelContext,
            lastMoment: moments.first,
            momentCount: moments.count
        )
        composerText = ""
    }

    private func submitFromComposer() {
        speech.stopListening()
        guard let p = prefRows.first else { return }
        // If we're in an active experience, continue from it rather than starting fresh
        if case .experience(let current) = session.liquidState {
            session.submitContinuation(
                rawInput: composerText,
                currentExperience: current,
                profile: profileRows.first,
                preferences: p,
                modelContext: modelContext,
                lastMoment: moments.first,
                momentCount: moments.count
            )
        } else {
            session.submit(
                rawInput: composerText,
                profile: profileRows.first,
                preferences: p,
                modelContext: modelContext,
                lastMoment: moments.first,
                momentCount: moments.count,
                skipClarification: true
            )
        }
        composerText = ""
    }

    private var isOnboarding: Bool {
        if case .onboarding = session.liquidState { return true }
        return false
    }

    /// Full-screen experience uses its own `NavigationStack` chrome (Close); hide the global header to avoid double bars.
    private var isExperienceSurface: Bool {
        if case .experience = session.liquidState { return true }
        return false
    }

    private func loadHomeIfIdle() async {
        guard case .idle = session.liquidState else { return }
        guard let p = prefRows.first, let profile = profileRows.first, profile.onboardingCompleted else { return }
        await session.loadHomePersonalization(
            profile: profile,
            preferences: p,
            lastMoment: moments.first,
            momentCount: moments.count
        )
    }

    private func seedIfNeeded() {
        if prefRows.isEmpty {
            modelContext.insert(UserPreferences())
        }
        if profileRows.isEmpty {
            modelContext.insert(WaypointUserProfile(onboardingCompleted: false))
        }
    }

    private func enterOnboardingIfNeeded() {
        guard let profile = profileRows.first, !profile.onboardingCompleted else { return }
        if case .idle = session.liquidState {
            session.liquidState = .onboarding(step: 0)
        }
    }

    // MARK: - Deck card hero expand overlay

    @ViewBuilder
    private func deckExpandedOverlay(hero: DeckCardHeroInfo) -> some View {
        ZStack {
            // Dimmed backdrop only — separate opacity transition so it doesn’t fight the geometry morph.
            Color.black.opacity(0.45)
                .ignoresSafeArea()
                .transition(.opacity)
                .onTapGesture {
                    withAnimation(.spring(response: 0.58, dampingFraction: 0.86)) {
                        expandedDeckHero = nil
                    }
                }

            // Expanded card panel: `matchedGeometryEffect` on the same shape layer as the deck card
            // (background + clip) before shadow, matching Medium / WWDC hero patterns.
            VStack(spacing: 0) {
                // Close button row
                HStack {
                    Spacer()
                    Button {
                        withAnimation(.spring(response: 0.58, dampingFraction: 0.86)) {
                            expandedDeckHero = nil
                        }
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 26))
                            .symbolRenderingMode(.hierarchical)
                            .foregroundStyle(WaypointTheme.textSecondary)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 4)

                // Scrollable detail content with NavigationStack for related-story push
                NavigationStack {
                    ScrollView {
                        MomentCardDetailScrollContent(card: hero.card) { ref in
                            if let p = ScriptureBookChapterParser.parse(ref) {
                                withAnimation(.spring(response: 0.58, dampingFraction: 0.86)) {
                                    expandedDeckHero = nil
                                }
                                scriptureDeepLink = p
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, WaypointTheme.Spacing.s6)
                        .padding(.vertical, WaypointTheme.Spacing.s4)
                    }
                    .frame(maxWidth: .infinity)
                    .background(Color.clear)
                    .scrollIndicators(.hidden)
                    .toolbar(.hidden, for: .navigationBar)
                    .navigationDestination(for: StoryCard.self) { story in
                        storyPushDestination(story: story)
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(expandedCardBackground(for: hero.card))
            .clipShape(RoundedRectangle(cornerRadius: WaypointTheme.Radius.large, style: .continuous))
            // .identity suppresses SwiftUI's default fade-in/out so only matchedGeometryEffect
            // drives the animation — without this the panel fades in like a modal sheet.
            .matchedGeometryEffect(id: hero.heroID, in: deckHeroNamespace, properties: .frame, isSource: false)
            .transition(.identity)
            .shadow(color: .black.opacity(0.22), radius: 28, x: 0, y: 12)
            .padding(.horizontal, 16)
            .padding(.vertical, 56)
        }
    }

    /// Card-type–matched background so the geometry morph looks seamless.
    @ViewBuilder
    private func expandedCardBackground(for card: MomentCard) -> some View {
        switch card {
        case .gospel:
            LinearGradient(
                colors: [
                    Color(red: 0.99, green: 0.97, blue: 0.90),
                    Color(red: 0.97, green: 0.94, blue: 0.82),
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .scripture:
            Color(red: 0.93, green: 0.96, blue: 1.00)
        case .prayer:
            Color(red: 0.95, green: 0.93, blue: 0.99)
        case .story:
            Color(red: 0.97, green: 0.95, blue: 0.91)
        }
    }

    /// Shared push destination for a related StoryCard tapped from any deck sheet.
    @ViewBuilder
    private func storyPushDestination(story: StoryCard) -> some View {
        ScrollView {
            DeckStoryDetailView(
                title: story.title,
                reference: story.scriptureRef,
                narrative: story.narrativeText,
                canOpenInBible: ScriptureBookChapterParser.parse(story.scriptureRef) != nil,
                onReadInBible: {
                    if let p = ScriptureBookChapterParser.parse(story.scriptureRef) {
                        scriptureDeepLink = p
                    }
                },
                relatedStories: AmbientContent.relatedStoryCards(for: story, limit: 3)
            )
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, WaypointTheme.Spacing.s6)
            .padding(.vertical, WaypointTheme.Spacing.s4)
        }
        .scrollIndicators(.hidden)
        .background(WaypointTheme.amberBackgroundGradient.ignoresSafeArea())
        .navigationTitle(story.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
