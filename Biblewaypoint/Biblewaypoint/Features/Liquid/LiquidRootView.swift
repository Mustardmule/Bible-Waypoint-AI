//
//  LiquidRootView.swift
//  Biblewaypoint
//

import SwiftUI
import SwiftData

struct LiquidRootView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var prefRows: [UserPreferences]
    @Query private var profileRows: [WaypointUserProfile]
    @State private var session = WaypointSession()
    @State private var composerText = ""
    @State private var scriptureSheet: (reference: String, text: String)?

    private let suggestions = [
        "I need peace",
        "I feel overwhelmed",
        "I need direction",
        "I’m struggling",
    ]

    var body: some View {
        mainColumn
            .background {
                BackgroundLayer()
            }
            .overlay {
                if session.showClarification {
                    ClarificationOverlayView(
                        onSelect: { choice in
                            guard let p = prefRows.first else { return }
                            session.applyClarification(choice: choice, preferences: p, modelContext: modelContext)
                        },
                        onDismiss: { session.showClarification = false }
                    )
                    .transition(.opacity)
                }
            }
        .sheet(isPresented: $session.showHistory) {
            if let p = prefRows.first {
                HistorySheetView(
                    onSelect: { m in
                        session.showHistory = false
                        composerText = m.userInputText
                        session.liquidState = .experience(
                            ExperienceComposer.composeLocally(userInput: m.userInputText, includePrayer: p.includePrayer)
                        )
                    },
                    onNewMoment: {
                        session.showHistory = false
                        session.resetToIdle()
                        composerText = ""
                    },
                    onClose: { session.showHistory = false }
                )
            }
        }
        .sheet(isPresented: $session.showSettings) {
            if let p = prefRows.first {
                SettingsSheetView(preferences: p, onClose: { session.showSettings = false })
            }
        }
        .fullScreenCover(isPresented: $session.showReadMode) {
            if let p = prefRows.first {
                ReadModeView(isPresented: $session.showReadMode, preferences: p)
            } else {
                ProgressView("Loading…")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(WaypointTheme.amberBackgroundGradient)
            }
        }
        .alert("If you’re in crisis", isPresented: $session.showCrisisAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Please reach out to a trusted person or local emergency services. This app is not a substitute for professional help.")
        }
        .sheet(item: Binding(
            get: { scriptureSheet.map { ScriptureItem(reference: $0.reference, text: $0.text) } },
            set: { scriptureSheet = $0.map { ($0.reference, $0.text) } }
        )) { item in
            NavigationStack {
                ScrollView {
                    VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
                        Text("“\(item.text)”")
                            .font(.custom("Georgia", size: WaypointTheme.FontSize.headline))
                        Text("— \(item.reference)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                }
                .navigationTitle("Scripture")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Done") { scriptureSheet = nil }
                    }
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
    }

    @ViewBuilder
    private var mainColumn: some View {
        VStack(spacing: 0) {
            if !isOnboarding {
                WaypointHeader(
                    onMenu: { session.showHistory = true },
                    onRead: { session.showReadMode = true },
                    onSettings: { session.showSettings = true }
                )
            }

            switch session.liquidState {
            case .idle, .listening, .generating:
                IdleInputView(
                    isCompressed: false,
                    text: $composerText,
                    suggestions: suggestions,
                    onSubmit: { submitFromIdle() },
                    onChip: { chip in
                        composerText = chip
                        submitFromIdle()
                    },
                    onJustRead: { session.showReadMode = true }
                )
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            case .experience(let model):
                ScrollView {
                    ExperienceSurfaceView(model: model) {
                        scriptureSheet = (model.scriptureReference, model.scriptureText)
                    }
                }
                .scrollIndicators(.hidden)
                .scrollDismissesKeyboard(.interactively)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .safeAreaInset(edge: .bottom, spacing: 0) {
                    experienceComposerBar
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

    /// Pinned above the home indicator; `ScrollView` content is inset so nothing is clipped.
    private var experienceComposerBar: some View {
        IdleInputView(
            isCompressed: true,
            text: $composerText,
            suggestions: suggestions,
            onSubmit: { submitFromComposer() },
            onChip: { _ in },
            onJustRead: { session.showReadMode = true }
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

    private func submitFromIdle() {
        guard let p = prefRows.first else { return }
        session.submit(rawInput: composerText, preferences: p, modelContext: modelContext)
    }

    private func submitFromComposer() {
        guard let p = prefRows.first else { return }
        session.submit(rawInput: composerText, preferences: p, modelContext: modelContext, skipClarification: true)
    }

    private var isOnboarding: Bool {
        if case .onboarding = session.liquidState { return true }
        return false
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
}

private struct ScriptureItem: Identifiable {
    var id: String { reference }
    let reference: String
    let text: String
}
