//
//  NovelModeView.swift
//  Biblewaypoint — Novel Mode: cinematic gospel story experience
//

import SwiftUI

// MARK: - View Model

@MainActor
@Observable
final class NovelModeViewModel {
    let story: GospelStory

    var phase: Phase = .stageDirection
    /// Words revealed so far for the active turn (used for overlapping fade-in).
    var revealedWords: [String] = []
    /// After skip/back-navigation, show one `Text` instead of per-word fades.
    var usePlainDialogueBody: Bool = false
    var currentTurnIndex: Int = 0
    /// Furthest turn auto-play has reached — turns below this show full text when revisited.
    private(set) var highWaterIndex: Int = 0
    var isComplete: Bool = false
    var isPaused: Bool = false

    private var revealTask: Task<Void, Never>?

    enum Phase: Equatable {
        case stageDirection
        case dialogue
    }

    init(story: GospelStory) {
        self.story = story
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

    // MARK: Lifecycle

    func start() {
        revealTask = Task {
            try? await Task.sleep(for: .seconds(5))
            guard !Task.isCancelled else { return }
            withAnimation(.easeInOut(duration: 0.8)) { phase = .dialogue }
            await revealCurrentTurn()
        }
    }

    func cancel() {
        revealTask?.cancel()
    }

    // MARK: Pacing engine — ~130 WPM

    private func revealCurrentTurn() async {
        guard let turn = currentTurn, !isPaused else { return }
        let words = turn.text.split(separator: " ").map(String.init)
        revealedWords = []
        usePlainDialogueBody = false

        // Pacing: interval between new words; each word's fade is longer so fades overlap.
        let msPerWord: Double = turn.speaker == .jesus ? 300 : 245

        for word in words {
            guard !Task.isCancelled else { return }
            var transaction = Transaction()
            transaction.animation = nil
            withTransaction(transaction) { revealedWords.append(word) }
            await Task.yield()
            try? await Task.sleep(for: .milliseconds(msPerWord))
        }

        try? await Task.sleep(for: .seconds(1.4))
        advance()
    }

    private func advance() {
        guard !isPaused else { return }
        if currentTurnIndex < story.turns.count - 1 {
            withAnimation(.spring(response: 0.55, dampingFraction: 0.82)) {
                currentTurnIndex += 1
                highWaterIndex = max(highWaterIndex, currentTurnIndex)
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
        if currentTurnIndex < highWaterIndex {
            // Already seen — jump with full text, no re-animation
            revealTask?.cancel()
            withAnimation(.spring(response: 0.55, dampingFraction: 0.82)) {
                currentTurnIndex += 1
                revealedWords = story.turns[currentTurnIndex].text.split(separator: " ").map(String.init)
                usePlainDialogueBody = true
            }
        } else {
            // At the frontier — skip current reveal then auto-advance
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
                isPulsing: viewModel.phase == .dialogue
            )
            .ignoresSafeArea()
        }
        .onAppear { viewModel.start() }
        .onDisappear { viewModel.cancel() }
    }

    // MARK: Close

    private var closeButton: some View {
        HStack {
            Button(action: onClose) {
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

            Text("Beginning in a moment…")
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(NovelTheme.textDim)

            Spacer()
        }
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
            showCursor: isActive && !viewModel.usePlainDialogueBody && !viewModel.isPaused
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
        .allowsHitTesting(isActive)
        .onTapGesture { viewModel.skipCurrentTurn() }
        // Entering card fades in quickly; exiting active card drifts upward with a
        // slow, relaxed ease-out so the recession feels gentle rather than sudden.
        .transition(.asymmetric(
            insertion: .opacity.animation(.easeIn(duration: 0.25)),
            removal: .offset(y: -32).combined(with: .opacity)
                        .animation(.easeOut(duration: 1.1))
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

    /// Longer than ms-between-words so the next word starts while the previous is still fading.
    private static let fadeDuration: Double = 0.58

    @State private var opacity: Double = 0

    var body: some View {
        Text(text)
            .font(font)
            .foregroundStyle(color)
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeOut(duration: Self.fadeDuration)) {
                    opacity = 1
                }
            }
    }
}

private struct DialogueBubbleView: View {
    let turn: DialogueTurn
    let bodyContent: NovelDialogueBody
    let isGhost: Bool
    let showCursor: Bool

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
                            color: dialogueColor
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
    @State private var pulse = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: theme.gradientColors,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            // Subtle center glow that breathes — hue matches story theme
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
