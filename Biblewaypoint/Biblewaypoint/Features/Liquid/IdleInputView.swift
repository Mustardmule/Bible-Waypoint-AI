//
//  IdleInputView.swift
//

import SwiftUI

struct IdleInputView: View {
    var isCompressed: Bool
    @Binding var text: String
    let suggestions: [String]
    var headlineTitle: String = "What are you going through?"
    var subtitle: String = "Share what's on your heart"
    var isLoadingHome: Bool = false
    /// When set, shows a system follow-up prompt (multi-turn prelude).
    var preludePrompt: String?
    var voiceListening: Bool = false
    var ambientCards: [AmbientCard] = []
    /// When true, headline/subtitle use the home-deck bottom CTA styling (wide pill + sparkle).
    var useHomeDeckBottomCTA: Bool = false
    var onVoiceMicTap: (() -> Void)?
    let onSubmit: () -> Void
    let onChip: (String) -> Void
    let onAmbientCard: ((AmbientCard) -> Void)?
    let onJustRead: () -> Void

    @FocusState private var isFieldFocused: Bool

    var body: some View {
        Group {
            if isCompressed {
                composerOnly
            } else {
                fullIdle
            }
        }
        // System keyboard accessory (bar directly above the keyboard) — standard iOS dismiss pattern.
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Button("Cancel", role: .cancel) {
                    isFieldFocused = false
                }
                .fontWeight(.semibold)
                Spacer()
            }
        }
    }

    private var fullIdle: some View {
        Group {
            if useHomeDeckBottomCTA {
                homeDeckIdleContent
            } else {
                legacyFullIdleScroll
            }
        }
    }

    /// Home + moment deck: single scroll lives in `LiquidRootView.idleColumn` — avoid nested `ScrollView` so keyboard dismiss works.
    private var homeDeckIdleContent: some View {
        VStack(spacing: 0) {
                if let prelude = preludePrompt, !prelude.isEmpty {
                    Text(prelude)
                        .font(.body.weight(.medium))
                        .foregroundStyle(WaypointTheme.textPrimary.opacity(0.9))
                        .multilineTextAlignment(.center)
                        .padding(WaypointTheme.Spacing.s4)
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                                .fill(WaypointTheme.whiteGlass.opacity(0.85))
                        )
                        .padding(.bottom, WaypointTheme.Spacing.s4)
                }

                VStack(spacing: WaypointTheme.Spacing.s3) {
                    if isLoadingHome {
                        ProgressView()
                            .tint(WaypointTheme.sendButton)
                            .padding(.bottom, 4)
                    }
                    VStack(spacing: WaypointTheme.Spacing.s3) {
                        HStack(spacing: 10) {
                            Image(systemName: "sparkles")
                                .font(.system(size: 17, weight: .medium))
                                .foregroundStyle(WaypointTheme.amberDeep.opacity(0.8))
                            Text(headlineTitle)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundStyle(WaypointTheme.textPrimary)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .padding(.horizontal, WaypointTheme.Spacing.s4)
                        .background(
                            ZStack {
                                Capsule()
                                    .fill(Color(red: 0.99, green: 0.98, blue: 0.96))
                                Capsule()
                                    .stroke(WaypointTheme.amberMuted.opacity(0.35), lineWidth: 1)
                            }
                        )
                        .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
                        Text(subtitle)
                            .font(.system(size: WaypointTheme.FontSize.bodySmall, weight: .regular))
                            .foregroundStyle(WaypointTheme.textSecondary)
                            .multilineTextAlignment(.center)
                    }
                    if voiceListening {
                        Text("Listening… speak, then tap the mic again to stop")
                            .font(.caption)
                            .foregroundStyle(WaypointTheme.accent.opacity(0.9))
                    }
                }
                .padding(.bottom, WaypointTheme.Spacing.s6)

                let isEmpty = text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                ZStack(alignment: .bottomTrailing) {
                    TextField("I'm feeling…", text: $text, axis: .vertical)
                        .lineLimit(3...8)
                        .padding(.horizontal, WaypointTheme.Spacing.s4)
                        .padding(.top, WaypointTheme.Spacing.s4)
                        .padding(.bottom, 52)
                        .frame(minHeight: 120)
                        .background(
                            WaypointTheme.whiteGlass,
                            in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                        )
                        .shadow(color: .black.opacity(0.1), radius: 1.5, y: 1)
                        .foregroundStyle(WaypointTheme.textPrimary)
                        .focused($isFieldFocused)

                    HStack(spacing: 8) {
                        if let mic = onVoiceMicTap {
                            Button(action: mic) {
                                Image(systemName: voiceListening ? "mic.fill" : "mic")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundStyle(voiceListening ? WaypointTheme.accent : WaypointTheme.textSecondary.opacity(0.6))
                                    .frame(width: 36, height: 36)
                                    .background(.ultraThinMaterial, in: Circle())
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(voiceListening ? "Stop voice input" : "Voice input")
                        }
                        Spacer()
                        Button(action: onSubmit) {
                            Image(systemName: "arrow.up")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundStyle(.white)
                                .frame(width: 36, height: 36)
                                .background(
                                    isEmpty ? WaypointTheme.sendButton.opacity(0.3) : WaypointTheme.sendButton,
                                    in: Circle()
                                )
                        }
                        .disabled(isEmpty)
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 10)
                    .padding(.bottom, 10)
                }
                .frame(maxWidth: .infinity)

                VStack(spacing: WaypointTheme.Spacing.s3) {
                    ForEach(suggestions, id: \.self) { s in
                        Button {
                            onChip(s)
                        } label: {
                            Text(s)
                                .font(.subheadline.weight(.medium))
                                .foregroundStyle(WaypointTheme.amberMuted.opacity(0.7))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, WaypointTheme.Spacing.s3)
                                .background(
                                    WaypointTheme.chipGlass,
                                    in: Capsule()
                                )
                                .shadow(color: .black.opacity(0.1), radius: 1.5, y: 1)
                        }
                    }
                }
                .padding(.top, WaypointTheme.Spacing.s3 + WaypointTheme.Spacing.s2)
                .opacity(text.isEmpty ? 1 : 0.5)

                if !ambientCards.isEmpty, let onCard = onAmbientCard {
                    AmbientCardStackView(cards: ambientCards, onTap: onCard)
                        .padding(.top, WaypointTheme.Spacing.s4)
                }

                Button(action: onJustRead) {
                    Text("Just read scripture →")
                        .font(.system(size: WaypointTheme.FontSize.bodySmall, weight: .medium))
                        .foregroundStyle(WaypointTheme.amberMuted.opacity(0.5))
                }
                .padding(.top, WaypointTheme.Spacing.s3 + WaypointTheme.Spacing.s4)
        }
        .padding(.horizontal, WaypointTheme.Spacing.s6)
        .padding(.bottom, 36)
        .frame(maxWidth: .infinity, alignment: .top)
    }

    private var legacyFullIdleScroll: some View {
        GeometryReader { geo in
            ScrollView {
                VStack(spacing: 0) {
                    Spacer(minLength: 0)

                    if let prelude = preludePrompt, !prelude.isEmpty {
                        Text(prelude)
                            .font(.body.weight(.medium))
                            .foregroundStyle(WaypointTheme.textPrimary.opacity(0.9))
                            .multilineTextAlignment(.center)
                            .padding(WaypointTheme.Spacing.s4)
                            .frame(maxWidth: .infinity)
                            .background(
                                RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                                    .fill(WaypointTheme.whiteGlass.opacity(0.85))
                            )
                            .padding(.bottom, WaypointTheme.Spacing.s4)
                    }

                    VStack(spacing: WaypointTheme.Spacing.s3) {
                        if isLoadingHome {
                            ProgressView()
                                .tint(WaypointTheme.sendButton)
                                .padding(.bottom, 4)
                        }
                        Text(headlineTitle)
                            .font(.system(size: 28, weight: .medium))
                            .multilineTextAlignment(.center)
                            .foregroundStyle(WaypointTheme.textPrimary)
                        Text(subtitle)
                            .font(.system(size: WaypointTheme.FontSize.body))
                            .foregroundStyle(WaypointTheme.textSecondary)
                        if voiceListening {
                            Text("Listening… speak, then tap the mic again to stop")
                                .font(.caption)
                                .foregroundStyle(WaypointTheme.accent.opacity(0.9))
                        }
                    }
                    .padding(.bottom, WaypointTheme.Spacing.s6)

                    let isEmpty = text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    ZStack(alignment: .bottomTrailing) {
                        TextField("I'm feeling…", text: $text, axis: .vertical)
                            .lineLimit(3...8)
                            .padding(.horizontal, WaypointTheme.Spacing.s4)
                            .padding(.top, WaypointTheme.Spacing.s4)
                            .padding(.bottom, 52) // room for buttons at bottom
                            .frame(minHeight: 120)
                            .background(
                                WaypointTheme.whiteGlass,
                                in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                            )
                            .shadow(color: .black.opacity(0.1), radius: 1.5, y: 1)
                            .foregroundStyle(WaypointTheme.textPrimary)
                            .focused($isFieldFocused)

                        HStack(spacing: 8) {
                            if let mic = onVoiceMicTap {
                                Button(action: mic) {
                                    Image(systemName: voiceListening ? "mic.fill" : "mic")
                                        .font(.system(size: 16, weight: .medium))
                                        .foregroundStyle(voiceListening ? WaypointTheme.accent : WaypointTheme.textSecondary.opacity(0.6))
                                        .frame(width: 36, height: 36)
                                        .background(.ultraThinMaterial, in: Circle())
                                }
                                .buttonStyle(.plain)
                                .accessibilityLabel(voiceListening ? "Stop voice input" : "Voice input")
                            }

                            Spacer()

                            Button(action: onSubmit) {
                                Image(systemName: "arrow.up")
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundStyle(.white)
                                    .frame(width: 36, height: 36)
                                    .background(
                                        isEmpty ? WaypointTheme.sendButton.opacity(0.3) : WaypointTheme.sendButton,
                                        in: Circle()
                                    )
                            }
                            .disabled(isEmpty)
                            .buttonStyle(.plain)
                        }
                        .padding(.horizontal, 10)
                        .padding(.bottom, 10)
                    }
                    .frame(maxWidth: .infinity)

                    VStack(spacing: WaypointTheme.Spacing.s3) {
                        ForEach(suggestions, id: \.self) { s in
                            Button {
                                onChip(s)
                            } label: {
                                Text(s)
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(WaypointTheme.amberMuted.opacity(0.7))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, WaypointTheme.Spacing.s3)
                                    .background(
                                        WaypointTheme.chipGlass,
                                        in: Capsule()
                                    )
                                    .shadow(color: .black.opacity(0.1), radius: 1.5, y: 1)
                            }
                        }
                    }
                    .padding(.top, WaypointTheme.Spacing.s3 + WaypointTheme.Spacing.s2)
                    .opacity(text.isEmpty ? 1 : 0.5)

                    if !ambientCards.isEmpty, let onCard = onAmbientCard {
                        AmbientCardStackView(cards: ambientCards, onTap: onCard)
                            .padding(.top, WaypointTheme.Spacing.s4)
                    }

                    Button(action: onJustRead) {
                        Text("Just read scripture →")
                            .font(.system(size: WaypointTheme.FontSize.bodySmall, weight: .medium))
                            .foregroundStyle(WaypointTheme.amberMuted.opacity(0.5))
                    }
                    .padding(.top, WaypointTheme.Spacing.s3 + WaypointTheme.Spacing.s4)

                    Spacer(minLength: 0)
                }
                .frame(minHeight: geo.size.height)
                .padding(.horizontal, WaypointTheme.Spacing.s6)
            }
            .scrollContentBackground(.hidden)
            .scrollDismissesKeyboard(.interactively)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var composerOnly: some View {
        VStack(spacing: 0) {
            Divider().opacity(0.2)
            HStack(alignment: .bottom, spacing: WaypointTheme.Spacing.s3) {
                TextField("Continue the conversation…", text: $text, axis: .vertical)
                    .lineLimit(1...5)
                    .padding(.horizontal, WaypointTheme.Spacing.s3 + 2)
                    .padding(.vertical, WaypointTheme.Spacing.s3)
                    .background(
                        .ultraThinMaterial,
                        in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                    )
                    .focused($isFieldFocused)
                if let mic = onVoiceMicTap {
                    Button(action: mic) {
                        Image(systemName: voiceListening ? "mic.fill" : "mic")
                            .foregroundStyle(voiceListening ? WaypointTheme.accent : WaypointTheme.textSecondary)
                            .padding(WaypointTheme.Spacing.s2)
                    }
                    .buttonStyle(.plain)
                }
                Button(action: onSubmit) {
                    Image(systemName: "paperplane.fill")
                        .foregroundStyle(.white)
                        .padding(WaypointTheme.Spacing.s3)
                        .background(
                            text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                                ? WaypointTheme.sendButton.opacity(0.35)
                                : WaypointTheme.sendButton,
                            in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                        )
                }
                .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .frame(minHeight: WaypointTheme.composerBarMinHeight)
            .padding(.horizontal, 0)
            .padding(.top, WaypointTheme.Spacing.s2)
            .padding(.bottom, 4)
        }
    }
}
