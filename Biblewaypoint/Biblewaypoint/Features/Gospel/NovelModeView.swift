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
    /// After skip, show one `Text` instead of per-word fades so the line doesn’t flash.
    var usePlainDialogueBody: Bool = false
    var currentTurnIndex: Int = 0
    var history: [DialogueTurn] = []
    var isComplete: Bool = false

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

    var progress: Double {
        guard !story.turns.isEmpty else { return 0 }
        return Double(currentTurnIndex) / Double(story.turns.count)
    }

    // MARK: Lifecycle

    func start() {
        Task {
            try? await Task.sleep(for: .seconds(5))
            withAnimation(.easeInOut(duration: 0.8)) {
                phase = .dialogue
            }
            await revealCurrentTurn()
        }
    }

    func cancel() {
        revealTask?.cancel()
    }

    // MARK: Pacing engine — ~130 WPM

    private func revealCurrentTurn() async {
        guard let turn = currentTurn else { return }
        let words = turn.text.split(separator: " ").map(String.init)
        revealedWords = []
        usePlainDialogueBody = false

        // Pacing: interval between new words; each word’s fade is longer so fades overlap.
        let msPerWord: Double = turn.speaker == .jesus ? 300 : 245

        for word in words {
            guard !Task.isCancelled else { return }
            var transaction = Transaction()
            transaction.animation = nil
            withTransaction(transaction) {
                revealedWords.append(word)
            }
            await Task.yield()
            try? await Task.sleep(for: .milliseconds(msPerWord))
        }

        // Pause at end of turn before advancing
        try? await Task.sleep(for: .seconds(1.4))
        advance()
    }

    private func advance() {
        guard let turn = currentTurn else { return }

        if currentTurnIndex < story.turns.count - 1 {
            withAnimation(.spring(response: 0.62, dampingFraction: 0.88)) {
                history.append(turn)
                if history.count > 3 { history.removeFirst() }
                currentTurnIndex += 1
                revealedWords = []
                usePlainDialogueBody = false
            }
            Task { await revealCurrentTurn() }
        } else {
            withAnimation(.easeIn(duration: 0.55)) {
                isComplete = true
            }
        }
    }

    /// Called when user taps anywhere during reveal — skips to full text of current turn.
    func skipToEndOfTurn() {
        guard let turn = currentTurn, !isComplete else { return }
        revealTask?.cancel()
        revealedWords = turn.text.split(separator: " ").map(String.init)
        usePlainDialogueBody = true
        Task {
            try? await Task.sleep(for: .seconds(0.8))
            advance()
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
        ZStack {
            NovelBackground(
                theme: backgroundTheme,
                isPulsing: viewModel.phase == .dialogue
            )
                .ignoresSafeArea()

            VStack(spacing: 0) {
                closeButton
                    .padding(.top, 12)
                    .padding(.horizontal, Self.horizontalGutter)

                if viewModel.phase == .stageDirection {
                    stageDirectionView(theme: backgroundTheme)
                        .padding(.horizontal, Self.horizontalGutter)
                        .transition(.opacity)
                } else {
                    dialogueView
                        .transition(.opacity)
                }
            }
            .frame(maxWidth: .infinity)
        }
        .onAppear { viewModel.start() }
        .onDisappear { viewModel.cancel() }
        .onTapGesture {
            if viewModel.phase == .dialogue && !viewModel.isComplete {
                viewModel.skipToEndOfTurn()
            }
        }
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

    // MARK: Dialogue

    private var dialogueView: some View {
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 14) {
                        // Ghost stack — previous turns, faded into background
                        ForEach(viewModel.history) { turn in
                            DialogueBubbleView(
                                turn: turn,
                                bodyContent: .plain(turn.text),
                                isGhost: true,
                                showCursor: false
                            )
                            .id("ghost_\(turn.id)")
                            .transition(.asymmetric(
                                insertion: .opacity.combined(with: .offset(y: 6)),
                                removal: .opacity
                            ))
                        }

                        // Active turn
                        if let current = viewModel.currentTurn, !viewModel.isComplete {
                            DialogueBubbleView(
                                turn: current,
                                bodyContent: viewModel.usePlainDialogueBody
                                    ? .plain(current.text)
                                    : .fadingWords(viewModel.revealedWords),
                                isGhost: false,
                                showCursor: true
                            )
                            .id("active_\(current.id)_\(viewModel.currentTurnIndex)")
                            .transition(.asymmetric(
                                insertion: .opacity.combined(with: .offset(y: 10)),
                                removal: .opacity.combined(with: .offset(y: -6))
                            ))
                        }

                        // Reflection prompts
                        if viewModel.isComplete {
                            reflectionView
                                .id("reflection")
                                .transition(.move(edge: .bottom).combined(with: .opacity))
                        }

                        // Invisible scroll target always at the bottom
                        Color.clear.frame(height: 1).id("scroll_bottom")
                    }
                    .padding(.vertical, WaypointTheme.Spacing.s6)
                    .padding(.horizontal, NovelModeView.horizontalGutter)
                }
                .scrollIndicators(.hidden)
                .defaultScrollAnchor(.bottom)
                // Keep bottom in view as each word is revealed
                .onChange(of: viewModel.revealedWords.count) { _, _ in
                    proxy.scrollTo("scroll_bottom", anchor: .bottom)
                }
                // Jump to bottom when a new turn begins
                .onChange(of: viewModel.currentTurnIndex) { _, _ in
                    proxy.scrollTo("scroll_bottom", anchor: .bottom)
                }
                // Jump to reflection prompts when story ends
                .onChange(of: viewModel.isComplete) { _, complete in
                    if complete {
                        withAnimation {
                            proxy.scrollTo("scroll_bottom", anchor: .bottom)
                        }
                    }
                }
            }

            if !viewModel.isComplete {
                progressBar
                    .padding(.horizontal, Self.horizontalGutter)
                    .padding(.bottom, WaypointTheme.Spacing.s6)
                    .padding(.top, WaypointTheme.Spacing.s3)
            }
        }
    }

    // MARK: Progress

    private var progressBar: some View {
        VStack(spacing: 8) {
            HStack(spacing: 5) {
                ForEach(Array(story.turns.enumerated()), id: \.offset) { index, _ in
                    Capsule()
                        .fill(progressColor(index: index))
                        .frame(width: index == viewModel.currentTurnIndex ? 36 : 20, height: 3)
                        .shadow(
                            color: index == viewModel.currentTurnIndex ? NovelTheme.gold.opacity(0.6) : .clear,
                            radius: 6
                        )
                        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: viewModel.currentTurnIndex)
                }
            }

            Text("\(viewModel.currentTurnIndex + 1) of \(story.turns.count)")
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(NovelTheme.textDim)
                .tracking(0.5)

            Text("Tap anywhere to skip ahead")
                .font(.system(size: 11, weight: .regular))
                .foregroundStyle(NovelTheme.textDim.opacity(0.6))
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
