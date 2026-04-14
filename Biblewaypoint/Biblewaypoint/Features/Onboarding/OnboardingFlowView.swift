//
//  OnboardingFlowView.swift
//  Biblewaypoint — 4-step onboarding (Figma / screenshot reference)
//

import SwiftData
import SwiftUI

struct OnboardingFlowView: View {
    @Bindable var profile: WaypointUserProfile
    let stepIndex: Int
    let onStepChange: (Int) -> Void
    let onComplete: () -> Void

    @State private var selectedMotivations: Set<String> = []
    @State private var selectedTopics: Set<String> = []
    @State private var bibleExperienceId: String = ""
    @State private var faithTraditionId: String = ""
    @State private var sessionLengthId: String = ""
    @State private var seasonalOn: Bool = true

    private let totalSteps = 4

    var body: some View {
        VStack(spacing: 0) {
            progressHeader
            ScrollView {
                VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
                    switch stepIndex {
                    case 0:
                        motivationStep
                    case 1:
                        topicsStep
                    case 2:
                        bibleExperienceStep
                    case 3:
                        calendarAndSeasonalStep
                    default:
                        EmptyView()
                    }
                }
                .padding(.horizontal, WaypointTheme.Spacing.s6)
                .padding(.bottom, WaypointTheme.Spacing.s4 + 4)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .scrollDismissesKeyboard(.interactively)
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            bottomActionBar
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .onAppear(perform: hydrateFromProfile)
        .onChange(of: stepIndex) { _, _ in
            hydrateFromProfile()
        }
    }

    // MARK: - Header (progress + STEP X OF 4)

    private var progressHeader: some View {
        VStack(spacing: 10) {
            HStack(spacing: 6) {
                ForEach(0..<totalSteps, id: \.self) { i in
                    Capsule()
                        .fill(i <= stepIndex ? WaypointTheme.accent : Color.gray.opacity(0.22))
                        .frame(height: 4)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal, WaypointTheme.Spacing.s6)

            Text("STEP \(stepIndex + 1) OF \(totalSteps)")
                .font(.caption.weight(.semibold))
                .tracking(0.8)
                .foregroundStyle(WaypointTheme.textSecondary.opacity(0.85))
        }
        .padding(.top, WaypointTheme.Spacing.s3)
        .padding(.bottom, WaypointTheme.Spacing.s4)
    }

    // MARK: - Step 1

    private var motivationStep: some View {
        VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s3) {
            Text("What's drawing you here today?")
                .font(.title2.weight(.bold))
                .foregroundStyle(WaypointTheme.textPrimary)
            Text("Select all that resonate with you")
                .font(.subheadline)
                .foregroundStyle(WaypointTheme.textSecondary)

            VStack(spacing: 10) {
                ForEach(OnboardingContent.motivationOptions, id: \.self) { option in
                    multiSelectRow(
                        title: option,
                        isSelected: selectedMotivations.contains(option)
                    ) {
                        toggle(&selectedMotivations, option)
                    }
                }
            }
            .padding(.top, 8)
        }
    }

    // MARK: - Step 2

    private var topicsStep: some View {
        VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s3) {
            Text("What's been weighing on your heart?")
                .font(.title2.weight(.bold))
                .foregroundStyle(WaypointTheme.textPrimary)
            Text("Choose the areas you'd like guidance in")
                .font(.subheadline)
                .foregroundStyle(WaypointTheme.textSecondary)

            Text("WHAT YOU'RE FEELING")
                .font(.caption.weight(.semibold))
                .tracking(1)
                .foregroundStyle(WaypointTheme.textSecondary.opacity(0.75))
                .padding(.top, 8)

            VStack(spacing: 10) {
                ForEach(OnboardingContent.feelingOptions, id: \.self) { option in
                    multiSelectRow(
                        title: option,
                        isSelected: selectedTopics.contains(option)
                    ) {
                        toggle(&selectedTopics, option)
                    }
                }
            }
        }
    }

    // MARK: - Step 3

    private var bibleExperienceStep: some View {
        VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s3) {
            Text("How familiar are you with Scripture?")
                .font(.title2.weight(.bold))
                .foregroundStyle(WaypointTheme.textPrimary)
            Text("This helps us personalize your experience")
                .font(.subheadline)
                .foregroundStyle(WaypointTheme.textSecondary)

            VStack(spacing: 10) {
                ForEach(OnboardingContent.bibleExperienceOptions) { opt in
                    singleSelectRow(
                        title: opt.title,
                        isSelected: bibleExperienceId == opt.id
                    ) {
                        bibleExperienceId = opt.id
                    }
                }
            }
            .padding(.top, 8)
        }
    }

    // MARK: - Step 4 — Faith tradition, session length, seasonal (PRD alignment)

    private var calendarAndSeasonalStep: some View {
        VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
            Text("Faith & rhythm")
                .font(.title2.weight(.bold))
                .foregroundStyle(WaypointTheme.textPrimary)

            Text("Faith tradition")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(WaypointTheme.textSecondary)

            VStack(spacing: 10) {
                ForEach(OnboardingContent.faithTraditions) { opt in
                    singleSelectRow(
                        title: opt.title,
                        isSelected: faithTraditionId == opt.id
                    ) {
                        faithTraditionId = opt.id
                    }
                }
            }

            Text("Typical time per session")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(WaypointTheme.textSecondary)
                .padding(.top, 4)

            VStack(spacing: 10) {
                ForEach(OnboardingContent.sessionLengthOptions) { opt in
                    singleSelectRow(
                        title: opt.title,
                        isSelected: sessionLengthId == opt.id
                    ) {
                        sessionLengthId = opt.id
                    }
                }
            }

            VStack(alignment: .leading, spacing: 0) {
                Toggle(isOn: $seasonalOn) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Observe Seasonal Content")
                            .font(.body.weight(.semibold))
                            .foregroundStyle(WaypointTheme.textPrimary)
                        Text("Advent, Lent, Easter, and other seasons when it fits your journey.")
                            .font(.caption)
                            .foregroundStyle(WaypointTheme.textSecondary)
                    }
                }
                .tint(WaypointTheme.accent)
                .padding(WaypointTheme.Spacing.s4)
            }
            .background(
                RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                    .fill(Color.white.opacity(0.72))
            )

            Text("You're all set! Your personalized spiritual experience is ready to begin.")
                .font(.subheadline)
                .foregroundStyle(WaypointTheme.textPrimary.opacity(0.88))
                .padding(WaypointTheme.Spacing.s4)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                        .fill(WaypointTheme.confirmationBeige)
                )
        }
    }

    // MARK: - Rows

    private func multiSelectRow(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: WaypointTheme.Spacing.s3) {
                Text(title)
                    .font(.body)
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(WaypointTheme.textPrimary)
                Spacer(minLength: 8)
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(isSelected ? WaypointTheme.accent : Color.gray.opacity(0.35))
            }
            .padding(.horizontal, WaypointTheme.Spacing.s4)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: WaypointTheme.Radius.small, style: .continuous)
                    .fill(WaypointTheme.whiteGlass)
                    .shadow(color: .black.opacity(0.04), radius: 2, y: 1)
            )
        }
        .buttonStyle(.plain)
    }

    private func singleSelectRow(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        multiSelectRow(title: title, isSelected: isSelected, action: action)
    }

    // MARK: - Bottom bar (Back + Continue)

    private var bottomActionBar: some View {
        VStack(spacing: 0) {
            Divider().opacity(0.12)
            HStack(alignment: .center, spacing: WaypointTheme.Spacing.s3) {
                if stepIndex > 0 {
                    Button("Back") {
                        onStepChange(stepIndex - 1)
                    }
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Color.gray.opacity(0.55))
                    .fixedSize(horizontal: true, vertical: true)
                }

                Spacer(minLength: 8)

                Button(action: primaryAction) {
                    HStack(spacing: 5) {
                        Text(primaryButtonTitle)
                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.semibold))
                    }
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(canContinue ? WaypointTheme.accent : WaypointTheme.accent.opacity(0.38))
                    )
                    .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .fixedSize(horizontal: true, vertical: true)
                .disabled(!canContinue)
            }
            .padding(.horizontal, WaypointTheme.Spacing.s6)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity)
            .background(.regularMaterial, ignoresSafeAreaEdges: .bottom)
        }
        .fixedSize(horizontal: false, vertical: true)
    }

    private var primaryButtonTitle: String {
        switch stepIndex {
        case totalSteps - 1:
            return "Begin Your Journey"
        default:
            return "Continue"
        }
    }

    private var canContinue: Bool {
        switch stepIndex {
        case 0: return !selectedMotivations.isEmpty
        case 1: return !selectedTopics.isEmpty
        case 2: return !bibleExperienceId.isEmpty
        case 3: return !faithTraditionId.isEmpty && !sessionLengthId.isEmpty
        default: return false
        }
    }

    private func primaryAction() {
        guard canContinue else { return }
        switch stepIndex {
        case 0:
            profile.motivationsJSON = ProfileJSONCoding.encodeStrings(Array(selectedMotivations).sorted())
            onStepChange(1)
        case 1:
            profile.topicsJSON = ProfileJSONCoding.encodeStrings(Array(selectedTopics).sorted())
            onStepChange(2)
        case 2:
            profile.experienceLevelRaw = bibleExperienceId
            onStepChange(3)
        case 3:
            profile.faithTraditionRaw = faithTraditionId
            profile.sessionLengthRaw = sessionLengthId
            profile.seasonalEnabled = seasonalOn
            profile.onboardingCompleted = true
            onComplete()
        default:
            break
        }
    }

    private func hydrateFromProfile() {
        selectedMotivations = Set(ProfileJSONCoding.decodeStrings(profile.motivationsJSON))
        selectedTopics = Set(ProfileJSONCoding.decodeStrings(profile.topicsJSON))
        bibleExperienceId = profile.experienceLevelRaw
        faithTraditionId = profile.faithTraditionRaw
        sessionLengthId = profile.sessionLengthRaw

        if sessionLengthId.isEmpty {
            sessionLengthId = "standard"
        }
        seasonalOn = profile.seasonalEnabled
    }

    private func toggle(_ set: inout Set<String>, _ value: String) {
        if set.contains(value) {
            set.remove(value)
        } else {
            set.insert(value)
        }
    }
}

// MARK: - Copy (screenshot)

private enum OnboardingContent {
    static let motivationOptions: [String] = [
        "I need peace and comfort",
        "I want to know God better",
        "I'm looking for direction",
        "I'm processing something difficult",
        "I want to build a daily habit",
        "I'm curious about Scripture",
    ]

    static let feelingOptions: [String] = [
        "Grief & Loss",
        "Anxiety & Fear",
        "Stress & Overwhelm",
        "Loneliness",
        "Anger or frustration",
        "Questions about faith",
        "Relationships",
        "Work or purpose",
    ]

    struct BibleExperienceOption: Identifiable {
        let id: String
        let title: String
    }

    static let bibleExperienceOptions: [BibleExperienceOption] = [
        BibleExperienceOption(id: "beginner", title: "I'm just beginning to explore"),
        BibleExperienceOption(id: "some", title: "I'm familiar with some parts of the Bible"),
        BibleExperienceOption(id: "regular", title: "I read Scripture regularly"),
        BibleExperienceOption(id: "deep", title: "I regularly study or teach from Scripture"),
    ]

    struct FaithTraditionOption: Identifiable {
        let id: String
        let title: String
    }

    static let faithTraditions: [FaithTraditionOption] = [
        FaithTraditionOption(id: "catholic", title: "Catholic"),
        FaithTraditionOption(id: "protestant", title: "Protestant / nondenominational"),
        FaithTraditionOption(id: "orthodox", title: "Orthodox"),
        FaithTraditionOption(id: "exploring", title: "Exploring / unsure"),
        FaithTraditionOption(id: "unspecified", title: "Prefer not to say"),
    ]

    struct SessionLengthOption: Identifiable {
        let id: String
        let title: String
    }

    static let sessionLengthOptions: [SessionLengthOption] = [
        SessionLengthOption(id: "brief", title: "Just a minute or two"),
        SessionLengthOption(id: "standard", title: "A few minutes"),
        SessionLengthOption(id: "relaxed", title: "When I have longer to sit with it"),
    ]
}
