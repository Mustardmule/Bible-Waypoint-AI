//
//  NovelModeView.swift
//  Biblewaypoint — Novel Mode: cinematic gospel story experience
//

import SwiftUI
import UIKit

// MARK: - Reading pace (persisted)

enum GospelReadingPace: String, CaseIterable, Identifiable {
    case slow
    case normal
    case fast
    /// Full line at once — no per-word fade.
    case instant

    var id: String { rawValue }

    private static let defaultsKey = "gospel.readingPace"

    static func load() -> GospelReadingPace {
        guard let raw = UserDefaults.standard.string(forKey: defaultsKey),
              let p = GospelReadingPace(rawValue: raw) else { return .normal }
        return p
    }

    func save() {
        UserDefaults.standard.set(rawValue, forKey: Self.defaultsKey)
    }

    var shortLabel: String {
        switch self {
        case .slow: return "Slow"
        case .normal: return "Normal"
        case .fast: return "Fast"
        case .instant: return "Instant"
        }
    }

    /// Opacity animation duration for each word (`NovelFadingWord`). Unused for `.instant`.
    var wordFadeDuration: Double {
        switch self {
        case .slow: return 1.05
        case .normal: return 0.82
        case .fast: return 0.52
        case .instant: return 0.82
        }
    }

    /// Scales delay between word starts and punctuation pauses.
    fileprivate var delayMultiplier: Double {
        switch self {
        case .slow: return 1.5
        case .normal: return 1.0
        case .fast: return 0.58
        case .instant: return 1.0
        }
    }

    func scaledBaseIntervalMs(speakerIsJesus: Bool) -> Double {
        let base = speakerIsJesus ? 210.0 : 175.0
        return base * delayMultiplier
    }

    func scaledPunctuationMs(_ raw: Double) -> Double {
        raw * delayMultiplier
    }
}

// MARK: - View Model

@MainActor
@Observable
final class NovelModeViewModel {
    let story: GospelStory

    /// User-chosen dialogue speed; persisted app-wide.
    private(set) var readingPace: GospelReadingPace

    var phase: Phase = .stageDirection
    /// Words revealed so far for the active turn (used for overlapping fade-in).
    var revealedWords: [String] = []
    /// After skip/back-navigation, show one `Text` instead of per-word fades.
    var usePlainDialogueBody: Bool = false
    var currentTurnIndex: Int = 0
    /// Furthest turn auto-play has reached — turns below this show full text when revisited.
    private(set) var highWaterIndex: Int = 0
    /// Index into story.imageNames, cycles forward on each turn advance.
    private(set) var currentImageIndex: Int = 0
    var isComplete: Bool = false
    var isPaused: Bool = false

    private var revealTask: Task<Void, Never>?

    // Haptic generators — prepared once and reused.
    private let advanceHaptic    = UIImpactFeedbackGenerator(style: .light)
    private let navHaptic        = UISelectionFeedbackGenerator()

    enum Phase: Equatable {
        case stageDirection
        case dialogue
    }

    init(story: GospelStory) {
        self.story = story
        self.readingPace = GospelReadingPace.load()
        advanceHaptic.prepare()
        navHaptic.prepare()
    }

    /// Persists choice and restarts the current turn’s reveal when speed changes.
    func setReadingPace(_ pace: GospelReadingPace) {
        guard pace != readingPace else { return }
        readingPace = pace
        pace.save()
        guard phase == .dialogue, currentTurn != nil, !isComplete else { return }
        revealTask?.cancel()
        guard !isPaused else { return }
        revealTask = Task { await revealCurrentTurn() }
    }

    private func postTurnPauseSeconds(wordCount: Int) -> Double {
        let base = wordCount <= 5 ? 2.6 : 1.4
        switch readingPace {
        case .instant:
            // Full line appears at once — pause long enough to read (~150 WPM feel + floor).
            let seconds = 3.0 + Double(wordCount) * 0.45
            return min(max(seconds, 3.5), 16.0)
        case .slow:
            return base * 1.15
        case .normal:
            return base
        case .fast:
            return base * 0.82
        }
    }

    var currentTurn: DialogueTurn? {
        guard currentTurnIndex < story.turns.count else { return nil }
        return story.turns[currentTurnIndex]
    }

    /// Up to 2 upcoming turns shown as "peek" cards stacked behind the active card.
    var peekTurns: [DialogueTurn] {
        guard !isComplete else { return [] }
        var result: [DialogueTurn] = []
        for i in 1...2 {
            let idx = currentTurnIndex + i
            if idx < story.turns.count { result.append(story.turns[idx]) }
        }
        return result
    }

    var canGoBack: Bool { currentTurnIndex > 0 && phase == .dialogue && !isComplete }
    var canGoForward: Bool { currentTurnIndex < story.turns.count - 1 && phase == .dialogue && !isComplete }

    /// The asset name for the current background image, or nil if none configured.
    var currentImageName: String? {
        guard !story.imageNames.isEmpty else { return nil }
        return story.imageNames[currentImageIndex % story.imageNames.count]
    }

    // MARK: Lifecycle

    func start() {
        revealTask = Task {
            try? await Task.sleep(for: .seconds(5))
            guard !Task.isCancelled else { return }
            beginDialogue()
        }
    }

    /// Skip the stage direction wait and jump straight into dialogue.
    func skipStageDirection() {
        guard phase == .stageDirection else { return }
        revealTask?.cancel()
        beginDialogue()
    }

    private func beginDialogue() {
        withAnimation(.easeInOut(duration: 0.8)) { phase = .dialogue }
        revealTask = Task { await revealCurrentTurn() }
    }

    func cancel() {
        revealTask?.cancel()
    }

    // MARK: Pacing engine — punctuation-aware ~130 WPM

    private func revealCurrentTurn() async {
        guard let turn = currentTurn, !isPaused else { return }
        let words = turn.text.split(separator: " ").map(String.init)

        // Instant: full line, no per-word animation.
        if readingPace == .instant {
            var transaction = Transaction()
            transaction.animation = nil
            withTransaction(transaction) {
                revealedWords = words
                usePlainDialogueBody = true
            }
            try? await Task.sleep(for: .seconds(postTurnPauseSeconds(wordCount: words.count)))
            guard !Task.isCancelled else { return }
            advance()
            return
        }

        revealedWords = []
        usePlainDialogueBody = false

        let baseMs = readingPace.scaledBaseIntervalMs(speakerIsJesus: turn.speaker == .jesus)

        for word in words {
            guard !Task.isCancelled else { return }
            var transaction = Transaction()
            transaction.animation = nil
            withTransaction(transaction) { revealedWords.append(word) }
            await Task.yield()

            let extra = readingPace.scaledPunctuationMs(Self.punctuationDelay(after: word))
            try? await Task.sleep(for: .milliseconds(baseMs + extra))
        }

        try? await Task.sleep(for: .seconds(postTurnPauseSeconds(wordCount: words.count)))
        guard !Task.isCancelled else { return }
        advance()
    }

    /// Returns additional milliseconds to wait after a word, based on trailing punctuation.
    private static func punctuationDelay(after word: String) -> Double {
        guard let last = word.last else { return 0 }
        switch last {
        case ".", "!", "?":  return 340   // end of sentence — full breath
        case "…":            return 280
        case ";":            return 190
        case ",", ":":       return 95
        case "—":            return 130
        default:             return 0
        }
    }

    private func advance() {
        guard !isPaused else { return }
        if currentTurnIndex < story.turns.count - 1 {
            advanceHaptic.impactOccurred()
            withAnimation(.spring(response: 0.55, dampingFraction: 0.82)) {
                currentTurnIndex += 1
                highWaterIndex = max(highWaterIndex, currentTurnIndex)
                if !story.imageNames.isEmpty {
                    currentImageIndex = (currentImageIndex + 1) % story.imageNames.count
                }
                revealedWords = []
                usePlainDialogueBody = false
            }
            revealTask = Task { await revealCurrentTurn() }
        } else {
            withAnimation(.easeIn(duration: 0.55)) { isComplete = true }
        }
    }

    // MARK: User Actions

    /// Tap on the active card — skips word-reveal and auto-advances.
    func skipCurrentTurn() {
        guard let turn = currentTurn, !isComplete else { return }
        revealTask?.cancel()
        revealedWords = turn.text.split(separator: " ").map(String.init)
        usePlainDialogueBody = true
        revealTask = Task {
            try? await Task.sleep(for: .seconds(0.8))
            advance()
        }
    }

    /// Navigate to the previous card — shows full text, pauses auto-play.
    func navigateBack() {
        guard canGoBack else { return }
        navHaptic.selectionChanged()
        revealTask?.cancel()
        withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) {
            currentTurnIndex -= 1
        }
        revealedWords = story.turns[currentTurnIndex].text.split(separator: " ").map(String.init)
        usePlainDialogueBody = true
        isPaused = true
    }

    /// Navigate forward. Already-seen turns show full text instantly; unseen turns skip the current reveal.
    func navigateForward() {
        guard canGoForward else { return }
        navHaptic.selectionChanged()
        if currentTurnIndex < highWaterIndex {
            revealTask?.cancel()
            withAnimation(.spring(response: 0.55, dampingFraction: 0.82)) {
                currentTurnIndex += 1
                revealedWords = story.turns[currentTurnIndex].text.split(separator: " ").map(String.init)
                usePlainDialogueBody = true
            }
        } else {
            skipCurrentTurn()
        }
    }

    /// Toggle auto-play pause. Unpausing restarts the word reveal for the current turn.
    func togglePause() {
        isPaused.toggle()
        if !isPaused {
            revealedWords = []
            usePlainDialogueBody = false
            revealTask?.cancel()
            revealTask = Task { await revealCurrentTurn() }
        } else {
            revealTask?.cancel()
        }
    }
}

// MARK: - Main View

struct NovelModeView: View {
    let story: GospelStory
    let onClose: () -> Void
    let onReflectionPrompt: (String) -> Void

    @State private var viewModel: NovelModeViewModel
    @State private var audioPlayer = AmbientAudioPlayer()

    /// Full-screen story: generous side margins so Close and bubbles stay clear of edges and safe area.
    private static let horizontalGutter: CGFloat = 32

    private var backgroundTheme: NovelBackgroundTheme {
        NovelBackgroundTheme.forStory(id: story.id)
    }

    init(story: GospelStory, onClose: @escaping () -> Void, onReflectionPrompt: @escaping (String) -> Void) {
        self.story = story
        self.onClose = onClose
        self.onReflectionPrompt = onReflectionPrompt
        _viewModel = State(initialValue: NovelModeViewModel(story: story))
    }

    var body: some View {
        VStack(spacing: 0) {
            closeButton
                .padding(.top, 12)

            if viewModel.phase == .stageDirection {
                stageDirectionView(theme: backgroundTheme)
                    .transition(.opacity)
            } else {
                cardStackView
                    .transition(.opacity)
            }
        }
        // Single horizontal gutter — applies uniformly to all content.
        .padding(.horizontal, Self.horizontalGutter)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background {
            NovelBackground(
                theme: backgroundTheme,
                isPulsing: viewModel.phase == .dialogue,
                imageName: viewModel.currentImageName,
                showImage: viewModel.phase == .dialogue
            )
            .ignoresSafeArea()
        }
        .onAppear { viewModel.start() }
        .onDisappear {
            viewModel.cancel()
            audioPlayer.stopNow()   // safety net — fade should have already finished
        }
        .onChange(of: viewModel.phase) { _, phase in
            if phase == .dialogue { audioPlayer.play() }
        }
        .onChange(of: viewModel.isComplete) { _, complete in
            if complete { audioPlayer.beginFadeOut() }
        }
    }

    // MARK: Close

    private var closeButton: some View {
        HStack {
            Button {
                // Fade music out first, then dismiss after the fade completes.
                let delay = audioPlayer.beginFadeOut()
                if delay > 0 {
                    Task { @MainActor in
                        try? await Task.sleep(for: .seconds(delay))
                        onClose()
                    }
                } else {
                    onClose()
                }
            } label: {
                ZStack {
                    Circle()
                        .fill(.ultraThinMaterial)
                        .frame(width: 36, height: 36)
                    Image(systemName: "xmark")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(NovelTheme.textDim)
                }
            }
            .buttonStyle(.plain)

            Spacer()

            // Reference label
            Text(story.reference)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(NovelTheme.textDim)

            Spacer()

            // Reading speed (persists)
            Menu {
                Picker("Reading speed", selection: Binding(
                    get: { viewModel.readingPace },
                    set: { viewModel.setReadingPace($0) }
                )) {
                    Text("Slow").tag(GospelReadingPace.slow)
                    Text("Normal").tag(GospelReadingPace.normal)
                    Text("Fast").tag(GospelReadingPace.fast)
                    Text("Instant (no animation)").tag(GospelReadingPace.instant)
                }
            } label: {
                ZStack {
                    Circle()
                        .fill(.ultraThinMaterial)
                        .frame(width: 36, height: 36)
                    Image(systemName: "speedometer")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(NovelTheme.textDim)
                }
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Reading speed, \(viewModel.readingPace.shortLabel)")

            // Mute / unmute ambient music
            Button {
                audioPlayer.isMuted.toggle()
            } label: {
                ZStack {
                    Circle()
                        .fill(.ultraThinMaterial)
                        .frame(width: 36, height: 36)
                    Image(systemName: audioPlayer.isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(audioPlayer.isMuted ? NovelTheme.textDim.opacity(0.5) : NovelTheme.textDim)
                        .contentTransition(.symbolEffect(.replace))
                }
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: Stage Direction

    private func stageDirectionView(theme: NovelBackgroundTheme) -> some View {
        VStack(spacing: WaypointTheme.Spacing.s8) {
            Spacer()

            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [theme.stageHaloInner, .clear],
                            center: .center, startRadius: 0, endRadius: 56
                        )
                    )
                    .frame(width: 112, height: 112)
                    .modifier(NovelPulse())

                Image(systemName: "book.closed")
                    .font(.system(size: 42, weight: .ultraLight))
                    .foregroundStyle(theme.stageIconAccent)
                    .modifier(NovelFloat())
            }

            Text(story.stageDirection)
                .font(.system(size: 17, weight: .regular).italic())
                .foregroundStyle(NovelTheme.textBright)
                .multilineTextAlignment(.center)
                .lineSpacing(7)

            Text("Tap anywhere to begin")
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(NovelTheme.textDim)

            Spacer()
        }
        .contentShape(Rectangle())
        .onTapGesture { viewModel.skipStageDirection() }
    }

    // MARK: Card Stack

    private var cardStackView: some View {
        VStack(spacing: 0) {
            Spacer(minLength: WaypointTheme.Spacing.s6)

            ZStack(alignment: .top) {
                if viewModel.isComplete {
                    reflectionView
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                } else {
                    // Iterate in back→front order so ZStack renders the active card on top.
                    // Stable turn-index IDs let SwiftUI animate scale/offset when the index advances
                    // rather than rebuilding all three cards from scratch.
                    ForEach(stackTurnIndices, id: \.self) { turnIdx in
                        stackCard(turnIdx: turnIdx)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            // Extra bottom padding so peek cards visibly peek out below the active card.
            .padding(.bottom, 34)
            .animation(.spring(response: 0.55, dampingFraction: 0.82), value: viewModel.currentTurnIndex)
            .animation(.easeIn(duration: 0.55), value: viewModel.isComplete)

            Spacer(minLength: WaypointTheme.Spacing.s4)

            if !viewModel.isComplete {
                navigationBar
                    .padding(.bottom, WaypointTheme.Spacing.s6)
                    .padding(.top, WaypointTheme.Spacing.s2)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    /// Turn indices for the visible card stack, ordered back → front so ZStack draws
    /// the active card last (on top). Stable across advances: SwiftUI can animate
    /// each card's scale/offset change when `currentTurnIndex` increments.
    private var stackTurnIndices: [Int] {
        let cur = viewModel.currentTurnIndex
        return (cur..<min(cur + 3, story.turns.count)).reversed()
    }

    @ViewBuilder
    private func stackCard(turnIdx: Int) -> some View {
        let depth = turnIdx - viewModel.currentTurnIndex   // 0 = active, 1 = first peek, 2 = back peek
        let isActive = depth == 0
        let scale = 1.0 - 0.05 * Double(depth)            // 1.0, 0.95, 0.90
        let yOffset = CGFloat(depth) * 10                  // 0, 10, 20 pt
        let cardOpacity: Double = isActive ? 1.0 : depth == 1 ? 0.55 : 0.28

        DialogueBubbleView(
            turn: story.turns[turnIdx],
            bodyContent: isActive
                ? (viewModel.usePlainDialogueBody
                    ? .plain(story.turns[turnIdx].text)
                    : .fadingWords(viewModel.revealedWords))
                : .plain(story.turns[turnIdx].text),
            isGhost: !isActive,
            showCursor: isActive && !viewModel.usePlainDialogueBody && !viewModel.isPaused,
            wordFadeDuration: viewModel.readingPace.wordFadeDuration
        )
        // Opaque dark backing on the active card so peek-card text can't bleed through
        // the bubble's intentionally semi-transparent fill.
        .background {
            if isActive {
                RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                    .fill(backgroundTheme.gradientColors.first ?? Color.black)
            }
        }
        .scaleEffect(scale, anchor: .top)
        .offset(y: yOffset)
        .opacity(cardOpacity)
        // Active card always renders above peek/exiting cards so removal fades
        // happen behind the incoming card rather than on top of it.
        .zIndex(isActive ? 1 : 0)
        .allowsHitTesting(isActive)
        .onTapGesture { viewModel.skipCurrentTurn() }
        // Entering card rises from slightly below — feels like it's arriving into the scene.
        // Exiting card drifts up and fades behind the new active card (zIndex keeps it below).
        .transition(.asymmetric(
            insertion: .offset(y: 16).combined(with: .opacity)
                        .animation(.spring(response: 0.48, dampingFraction: 0.82)),
            removal: .offset(y: -24).combined(with: .opacity)
                        .animation(.easeOut(duration: 0.7))
        ))
    }

    // MARK: Navigation Bar

    private var navigationBar: some View {
        HStack(spacing: WaypointTheme.Spacing.s3) {
            // Back
            Button(action: viewModel.navigateBack) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(viewModel.canGoBack ? NovelTheme.gold : NovelTheme.gold.opacity(0.22))
                    .frame(width: 38, height: 38)
                    .background(.ultraThinMaterial, in: Circle())
            }
            .buttonStyle(.plain)
            .disabled(!viewModel.canGoBack)

            // Progress dots
            HStack(spacing: 4) {
                ForEach(Array(story.turns.enumerated()), id: \.offset) { index, _ in
                    Capsule()
                        .fill(progressColor(index: index))
                        .frame(width: index == viewModel.currentTurnIndex ? 20 : 5, height: 3)
                        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: viewModel.currentTurnIndex)
                }
            }
            .frame(maxWidth: .infinity)

            // Pause / Play
            Button(action: viewModel.togglePause) {
                Image(systemName: viewModel.isPaused ? "play.fill" : "pause.fill")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(NovelTheme.gold)
                    .frame(width: 38, height: 38)
                    .background(.ultraThinMaterial, in: Circle())
            }
            .buttonStyle(.plain)

            // Forward / Skip
            Button(action: viewModel.navigateForward) {
                Image(systemName: "chevron.right")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(viewModel.canGoForward ? NovelTheme.gold : NovelTheme.gold.opacity(0.22))
                    .frame(width: 38, height: 38)
                    .background(.ultraThinMaterial, in: Circle())
            }
            .buttonStyle(.plain)
            .disabled(!viewModel.canGoForward)
        }
    }

    private func progressColor(index: Int) -> Color {
        if index < viewModel.currentTurnIndex {
            return NovelTheme.gold.opacity(0.45)
        } else if index == viewModel.currentTurnIndex {
            return NovelTheme.gold
        } else {
            return NovelTheme.gold.opacity(0.15)
        }
    }

    // MARK: Reflection

    private var reflectionView: some View {
        VStack(alignment: .leading, spacing: 14) {
            Divider()
                .background(NovelTheme.gold.opacity(0.2))
                .padding(.bottom, 4)

            Text("What speaks to you?")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(NovelTheme.textDim)
                .padding(.horizontal, 4)

            ForEach(story.reflectionPrompts, id: \.self) { prompt in
                Button {
                    onReflectionPrompt(prompt)
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "sparkle")
                            .font(.system(size: 12, weight: .light))
                            .foregroundStyle(NovelTheme.gold.opacity(0.7))

                        Text(prompt)
                            .font(.system(size: 14, weight: .regular))
                            .foregroundStyle(NovelTheme.textBright.opacity(0.9))
                            .multilineTextAlignment(.leading)

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(NovelTheme.textDim.opacity(0.5))
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 13)
                    .background {
                        RoundedRectangle(cornerRadius: WaypointTheme.Radius.small, style: .continuous)
                            .fill(Color.white.opacity(0.08))
                            .overlay(
                                RoundedRectangle(cornerRadius: WaypointTheme.Radius.small, style: .continuous)
                                    .strokeBorder(Color.white.opacity(0.12), lineWidth: 1)
                            )
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, WaypointTheme.Spacing.s4)
    }
}

// MARK: - Dialogue Bubble

private enum NovelDialogueBody {
    case plain(String)
    case fadingWords([String])
}

/// Wraps subviews left-to-right with line breaks; line spacing matches Georgia dialogue line spacing.
private struct NovelWordFlowLayout: Layout {
    var lineSpacing: CGFloat = 6

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        layoutFrames(subviews: subviews, maxWidth: proposal.replacingUnspecifiedDimensions().width).size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = layoutFrames(subviews: subviews, maxWidth: bounds.width)
        for (i, subview) in subviews.enumerated() {
            subview.place(
                at: CGPoint(x: bounds.minX + result.frames[i].minX, y: bounds.minY + result.frames[i].minY),
                proposal: .unspecified
            )
        }
    }

    private func layoutFrames(subviews: Subviews, maxWidth: CGFloat) -> (size: CGSize, frames: [CGRect]) {
        var frames: [CGRect] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var lineHeight: CGFloat = 0
        let usableWidth = maxWidth.isFinite && maxWidth > 0 ? maxWidth : 10_000

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x > 0 && x + size.width > usableWidth {
                x = 0
                y += lineHeight + lineSpacing
                lineHeight = 0
            }
            frames.append(CGRect(x: x, y: y, width: size.width, height: size.height))
            lineHeight = max(lineHeight, size.height)
            x += size.width
        }
        let totalHeight = y + lineHeight
        return (CGSize(width: usableWidth, height: totalHeight), frames)
    }
}

private struct NovelFadingWord: View {
    let text: String
    let font: Font
    let color: Color
    /// When true, the word blooms with a warm gold shadow as it fades in (Jesus only).
    var jesusSpeaker: Bool = false
    /// Matched to `GospelReadingPace.wordFadeDuration` for slow / normal / fast.
    var fadeDuration: Double = 0.82

    @State private var opacity: Double = 0
    /// Shadow radius animates from soft peak → 0 as the word settles.
    @State private var shimmerRadius: CGFloat = 4

    var body: some View {
        Text(text)
            .font(font)
            .foregroundStyle(color)
            .opacity(opacity)
            .shadow(
                color: jesusSpeaker ? NovelTheme.gold.opacity(opacity * 0.38) : .clear,
                radius: shimmerRadius,
                x: 0, y: 0
            )
            .onAppear {
                // easeInOut: slow emergence at the start avoids the harsh “snap” of easeOut.
                withAnimation(.easeInOut(duration: fadeDuration)) {
                    opacity = 1
                }
                if jesusSpeaker {
                    withAnimation(.easeInOut(duration: fadeDuration * 1.35)) {
                        shimmerRadius = 0
                    }
                }
            }
    }
}

private struct DialogueBubbleView: View {
    let turn: DialogueTurn
    let bodyContent: NovelDialogueBody
    let isGhost: Bool
    let showCursor: Bool
    var wordFadeDuration: Double = 0.82

    private var dialogueFont: Font { .custom("Georgia", size: 16) }
    private var dialogueColor: Color {
        isGhost ? NovelTheme.textBright.opacity(0.55) : NovelTheme.textBright
    }

    @ViewBuilder
    private var dialogueTextBlock: some View {
        switch bodyContent {
        case .plain(let text):
            Text(text)
                .font(dialogueFont)
                .foregroundStyle(dialogueColor)
                .lineSpacing(6)
                .multilineTextAlignment(.leading)
        case .fadingWords(let words):
            // ZStack anchors the card to its *final* height immediately (invisible full-text
            // sits behind the word-reveal overlay). Without this the card would grow word-by-word.
            ZStack(alignment: .topLeading) {
                Text(turn.text)
                    .font(dialogueFont)
                    .lineSpacing(6)
                    .multilineTextAlignment(.leading)
                    .opacity(0)          // invisible — layout anchor only

                NovelWordFlowLayout(lineSpacing: 6) {
                    ForEach(Array(words.enumerated()), id: \.offset) { index, word in
                        NovelFadingWord(
                            text: index == 0 ? word : " \(word)",
                            font: dialogueFont,
                            color: dialogueColor,
                            jesusSpeaker: turn.speaker == .jesus,
                            fadeDuration: wordFadeDuration
                        )
                    }
                }
            }
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Speaker label
            HStack(spacing: 5) {
                speakerIcon
                Text(turn.speaker.label.uppercased())
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(speakerLabelColor)
                    .tracking(1.2)
            }

            HStack(alignment: .bottom, spacing: 4) {
                dialogueTextBlock
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)

                if showCursor && !isGhost {
                    NovelCursorView()
                        .padding(.bottom, 1)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 18)
        .padding(.vertical, 16)
        .background {
            RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                .fill(bubbleFill)
                .overlay(
                    RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                        .strokeBorder(bubbleBorder, lineWidth: 1)
                )
        }
        .opacity(isGhost ? 0.36 : 1.0)
        .scaleEffect(isGhost ? 0.99 : 1.0, anchor: .center)
        .blur(radius: isGhost ? 0.35 : 0)
        .animation(.easeInOut(duration: 0.72), value: isGhost)
    }

    @ViewBuilder
    private var speakerIcon: some View {
        switch turn.speaker {
        case .jesus:
            Image(systemName: "sun.max.fill")
                .font(.system(size: 9))
                .foregroundStyle(NovelTheme.gold)
        case .narrator:
            Image(systemName: "text.alignleft")
                .font(.system(size: 9))
                .foregroundStyle(NovelTheme.textDim)
        case .named:
            Image(systemName: "person.fill")
                .font(.system(size: 9))
                .foregroundStyle(NovelTheme.gold.opacity(0.7))
        }
    }

    private var speakerLabelColor: Color {
        switch turn.speaker {
        case .jesus:    return NovelTheme.gold
        case .narrator: return NovelTheme.textDim
        case .named:    return NovelTheme.gold.opacity(0.8)
        }
    }

    private var bubbleFill: Color {
        switch turn.speaker {
        case .jesus:    return NovelTheme.gold.opacity(0.18)
        case .narrator: return Color.white.opacity(0.07)
        case .named:    return NovelTheme.gold.opacity(0.10)
        }
    }

    private var bubbleBorder: Color {
        switch turn.speaker {
        case .jesus:    return NovelTheme.gold.opacity(0.28)
        case .narrator: return Color.white.opacity(0.08)
        case .named:    return NovelTheme.gold.opacity(0.15)
        }
    }
}

// MARK: - Cursor

private struct NovelCursorView: View {
    @State private var visible = true

    var body: some View {
        Rectangle()
            .fill(NovelTheme.gold.opacity(0.7))
            .frame(width: 2, height: 15)
            .opacity(visible ? 1 : 0)
            .padding(.leading, 2)
            .onAppear {
                withAnimation(.easeInOut(duration: 0.6).repeatForever(autoreverses: true)) {
                    visible = false
                }
            }
    }
}

// MARK: - Background

private struct NovelBackground: View {
    let theme: NovelBackgroundTheme
    let isPulsing: Bool
    /// Asset name for the background photo. Fades in when non-nil; cross-fades when changed.
    var imageName: String? = nil
    /// Controls whether the image is visible (false = faded out, e.g. during stage direction).
    var showImage: Bool = false

    @State private var pulse = false
    /// Ken Burns: each image slowly zooms in from 1.0 → kenBurnsTarget over its display lifetime.
    @State private var kenBurnsScale: CGFloat = 1.0
    private static let kenBurnsTarget: CGFloat = 1.07
    private static let kenBurnsDuration: TimeInterval = 14.0

    var body: some View {
        ZStack {
            // 1. Photo layer with Ken Burns slow zoom
            if let name = imageName {
                Image(name)
                    .resizable()
                    .scaledToFill()
                    .scaleEffect(kenBurnsScale, anchor: .center)
                    .opacity(showImage ? 0.32 : 0)
                    .clipped()
                    .transition(.opacity)
                    .id(name)
                    .onAppear { startKenBurns() }
                    .onChange(of: name) { _, _ in resetKenBurns() }
            }

            // 2. Dark gradient overlay — slightly less opaque when an image is showing
            LinearGradient(
                colors: theme.gradientColors.map { $0.opacity(imageName != nil && showImage ? 0.78 : 1.0) },
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            // 3. Subtle center glow that breathes — hue matches story theme
            RadialGradient(
                colors: [
                    theme.radialGlowHigh.opacity(pulse ? 0.22 : 0.10),
                    .clear
                ],
                center: .center,
                startRadius: 0,
                endRadius: 320
            )
        }
        .animation(.easeInOut(duration: 2.0), value: imageName)
        .animation(.easeInOut(duration: 1.8), value: showImage)
        .onAppear {
            guard isPulsing else { return }
            withAnimation(.easeInOut(duration: 3.5).repeatForever(autoreverses: true)) {
                pulse = true
            }
        }
        .onChange(of: isPulsing) { _, on in
            if on {
                withAnimation(.easeInOut(duration: 3.5).repeatForever(autoreverses: true)) {
                    pulse = true
                }
            }
        }
    }

    private func startKenBurns() {
        kenBurnsScale = 1.0
        withAnimation(.linear(duration: Self.kenBurnsDuration)) {
            kenBurnsScale = Self.kenBurnsTarget
        }
    }

    private func resetKenBurns() {
        kenBurnsScale = 1.0
        withAnimation(.linear(duration: Self.kenBurnsDuration)) {
            kenBurnsScale = Self.kenBurnsTarget
        }
    }
}

// MARK: - Animation Modifiers

private struct NovelFloat: ViewModifier {
    @State private var up = false
    func body(content: Content) -> some View {
        content
            .offset(y: up ? -7 : 7)
            .onAppear {
                withAnimation(.easeInOut(duration: 2.8).repeatForever(autoreverses: true)) {
                    up = true
                }
            }
    }
}

private struct NovelPulse: ViewModifier {
    @State private var big = false
    func body(content: Content) -> some View {
        content
            .scaleEffect(big ? 1.15 : 1.0)
            .opacity(big ? 0.55 : 0.25)
            .onAppear {
                withAnimation(.easeInOut(duration: 2.2).repeatForever(autoreverses: true)) {
                    big = true
                }
            }
    }
}

// MARK: - Design Tokens (Novel Mode palette)

private enum NovelTheme {
    /// Warm cream-gold text
    static let textBright = Color(red: 1.00, green: 0.95, blue: 0.84)
    /// Dim amber label
    static let textDim    = Color(red: 1.00, green: 0.85, blue: 0.60).opacity(0.55)
    /// Accent gold
    static let gold       = Color(red: 1.00, green: 0.87, blue: 0.55)
}
