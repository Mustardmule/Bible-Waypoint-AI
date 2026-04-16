//
//  LaunchScreenView.swift
//  Biblewaypoint — one-time animated splash (golden hour, WAYPOINT wordmark)
//

import SwiftUI

// MARK: - Palette (Tailwind amber-700 / 800 / 900)

private enum LaunchPalette {
    static let amber900 = Color(red: 120 / 255, green: 53 / 255, blue: 15 / 255)
    static let amber800 = Color(red: 146 / 255, green: 64 / 255, blue: 14 / 255)
    static let amber700 = Color(red: 180 / 255, green: 83 / 255, blue: 9 / 255)
    static let beigeWarm = Color(red: 0.96, green: 0.88, blue: 0.72)

    /// Light type on photo backgrounds (readable vs dark amber).
    static let parchmentTitle = Color(red: 0.99, green: 0.96, blue: 0.92)
    static let parchmentLabel = Color(red: 0.94, green: 0.89, blue: 0.82)
}

// MARK: - Grain (1.5% layer opacity)

private struct LCG: RandomNumberGenerator {
    private var state: UInt64
    init(seed: UInt64) { state = seed }
    mutating func next() -> UInt64 {
        state = state &* 636_413_622_384_679_3005 &+ 1
        return state
    }
}

private struct GrainOverlay: View {
    private let dotCount = 14_000

    var body: some View {
        Canvas { context, size in
            var rng = LCG(seed: 0xC1_4F_3A)
            for _ in 0..<dotCount {
                let x = CGFloat.random(in: 0...size.width, using: &rng)
                let y = CGFloat.random(in: 0...size.height, using: &rng)
                let r = CGRect(x: x, y: y, width: 1.2, height: 1.2)
                context.fill(Path(ellipseIn: r), with: .color(.white))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .opacity(0.015)
        .blendMode(.overlay)
        .allowsHitTesting(false)
    }
}

// MARK: - Launch screen

struct LaunchScreenView: View {
    var onDismiss: () -> Void

    @State private var backgroundScale: CGFloat = 1.05
    // Start fully visible — the static UILaunchScreen already showed this photo, so no fade-in needed.
    @State private var backgroundOpacity: Double = 1.0
    @State private var wordmarkOffset: CGFloat = 20
    @State private var wordmarkOpacity: Double = 0
    @State private var lineScale: CGFloat = 0
    @State private var taglineOpacity: Double = 0
    @State private var indicatorOpacity: Double = 0
    @State private var indicatorPulse: CGFloat = 1
    @State private var rootOpacity: Double = 1

    private let bibleLabelSize: CGFloat = 14
    private let wordmarkSize: CGFloat = 32
    private let taglineSize: CGFloat = 12

    var body: some View {
        ZStack {
            backgroundStack
            contentColumn
            GrainOverlay()
            indicatorDot
        }
        .ignoresSafeArea()
        .opacity(rootOpacity)
        .onAppear {
            runIntroAnimations()
            scheduleExitFade()
        }
    }

    private var backgroundStack: some View {
        ZStack {
            // Opaque base — matches LaunchBackground color asset so the static → animated transition is seamless.
            Color(red: 0.200, green: 0.098, blue: 0.035)

            Image("LaunchSacredLightRays")
                .resizable()
                .scaledToFill()
                .scaleEffect(backgroundScale)
                .opacity(backgroundOpacity)
                .frame(minWidth: 0, minHeight: 0)
                .clipped()

            LaunchPalette.amber800.opacity(0.34)
                .blendMode(.multiply)
                .allowsHitTesting(false)

            // Soft atmospheric wash (no tight circular spotlight behind the wordmark).
            LinearGradient(
                colors: [
                    LaunchPalette.beigeWarm.opacity(0.14),
                    Color.clear,
                    LaunchPalette.amber900.opacity(0.22),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .allowsHitTesting(false)

            // Very broad, low-contrast haze; blurred so edges stay diffuse.
            RadialGradient(
                colors: [
                    LaunchPalette.beigeWarm.opacity(0.12),
                    LaunchPalette.amber700.opacity(0.06),
                    Color.clear,
                ],
                center: UnitPoint(x: 0.5, y: 0.38),
                startRadius: 80,
                endRadius: 900
            )
            .blur(radius: 48)
            .allowsHitTesting(false)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var contentColumn: some View {
        GeometryReader { geo in
            VStack(spacing: 14) {
                VStack(spacing: 6) {
                    Text("BIBLE")
                        .font(waypointTitleFont(size: bibleLabelSize))
                        .foregroundStyle(LaunchPalette.parchmentLabel)
                        .kerning(bibleLabelSize * 0.2)
                        .textCase(.uppercase)

                    Text("WAYPOINT")
                        .font(waypointTitleFont(size: wordmarkSize))
                        .foregroundStyle(LaunchPalette.parchmentTitle)
                        .kerning(wordmarkSize * 0.15)
                }
                .opacity(wordmarkOpacity)
                .offset(y: wordmarkOffset)
                .shadow(color: Color.black.opacity(0.35), radius: 6, x: 0, y: 2)
                .shadow(color: Color.black.opacity(0.2), radius: 1, x: 0, y: 1)

                lineDivider

                Text("A Sacred Pause")
                    .font(.system(size: taglineSize, weight: .medium, design: .default))
                    .foregroundStyle(LaunchPalette.parchmentLabel.opacity(0.92))
                    .textCase(.uppercase)
                    .kerning(taglineSize * 0.3)
                    .opacity(taglineOpacity)
                    .shadow(color: Color.black.opacity(0.3), radius: 4, x: 0, y: 1)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, 24)
            .offset(y: -geo.size.height * 0.06)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var lineDivider: some View {
        RoundedRectangle(cornerRadius: 0.5)
            .fill(
                LinearGradient(
                    colors: [
                        Color.clear,
                        LaunchPalette.amber700.opacity(0.95),
                        Color.clear,
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .frame(width: 240, height: 1)
            .scaleEffect(x: lineScale, y: 1, anchor: .center)
    }

    private var indicatorDot: some View {
        VStack {
            Spacer()
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color.white.opacity(0.95), LaunchPalette.amber700.opacity(0.6)],
                        center: .center,
                        startRadius: 0,
                        endRadius: 6
                    )
                )
                .frame(width: 8, height: 8)
                .scaleEffect(indicatorPulse)
                .opacity(indicatorOpacity)
                .padding(.bottom, 36)
        }
        .allowsHitTesting(false)
    }

    private func waypointTitleFont(size: CGFloat) -> Font {
        let candidates = ["CrimsonProRoman-Regular", "Crimson Pro", "CrimsonPro-Regular"]
        for name in candidates where UIFont(name: name, size: size) != nil {
            return Font.custom(name, size: size)
        }
        return Font.system(size: size, weight: .regular, design: .serif)
    }

    private func runIntroAnimations() {
        // Subtle zoom only — photo is already visible from the static UILaunchScreen.
        withAnimation(.easeOut(duration: 1.5)) {
            backgroundScale = 1.0
        }

        Task { @MainActor in
            try? await Task.sleep(for: .seconds(0.2))
            withAnimation(.easeOut(duration: 1.2)) {
                wordmarkOffset = 0
                wordmarkOpacity = 1
            }
        }

        Task { @MainActor in
            try? await Task.sleep(for: .seconds(0.8))
            withAnimation(.easeOut(duration: 1.0)) {
                lineScale = 1.0
            }
        }

        Task { @MainActor in
            try? await Task.sleep(for: .seconds(1.2))
            withAnimation(.easeOut(duration: 1.0)) {
                taglineOpacity = 1
            }
        }

        Task { @MainActor in
            try? await Task.sleep(for: .seconds(1.5))
            indicatorOpacity = 1
            withAnimation(.easeInOut(duration: 0.55).repeatCount(2, autoreverses: true)) {
                indicatorPulse = 1.35
            }
            try? await Task.sleep(for: .seconds(1.35))
            withAnimation(.easeOut(duration: 0.45)) {
                indicatorOpacity = 0
                indicatorPulse = 1
            }
        }
    }

    private func scheduleExitFade() {
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(5))
            withAnimation(.timingCurve(0.43, 0.13, 0.23, 0.96, duration: 0.85)) {
                rootOpacity = 0
            }
            try? await Task.sleep(for: .seconds(0.9))
            onDismiss()
        }
    }
}

#Preview {
    LaunchScreenView(onDismiss: {})
}
