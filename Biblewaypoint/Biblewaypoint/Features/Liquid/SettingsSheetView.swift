//
//  SettingsSheetView.swift
//  Biblewaypoint
//

import SwiftUI
import SwiftData

struct SettingsSheetView: View {
    @Bindable var preferences: UserPreferences
    @Bindable var profile: WaypointUserProfile
    var tracker: ReadingTrackerViewModel
    let onClose: () -> Void

    @State private var showResetConfirm = false

    var body: some View {
        NavigationStack {
            ZStack {
                WaypointTheme.amberBackgroundGradient
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {

                        experienceSection
                        aboutYouSection
                        readingTrackerSection
                        notificationsSection

                        Spacer(minLength: WaypointTheme.Spacing.s8)
                    }
                    .padding(.horizontal, WaypointTheme.Spacing.s6)
                    .padding(.top, WaypointTheme.Spacing.s4)
                    .padding(.bottom, WaypointTheme.Spacing.s8)
                }
                .scrollIndicators(.hidden)
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done", action: onClose)
                        .fontWeight(.semibold)
                        .foregroundStyle(WaypointTheme.accent)
                }
            }
            .alert("Reset reading history?", isPresented: $showResetConfirm) {
                Button("Reset", role: .destructive) { tracker.resetAllDates() }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("This will permanently erase all your tracked reading days and your current streak.")
            }
        }
    }

    // MARK: - Experience

    private var experienceSection: some View {
        SettingsSection(title: "Experience") {
            SettingsPickerRow(
                label: "Tone",
                icon: "waveform",
                selection: $preferences.tone,
                options: tones.map { SettingsOption(id: $0, label: $0) }
            )
            settingsDivider
            SettingsPickerRow(
                label: "Depth",
                icon: "dial.medium",
                selection: $preferences.experienceDepth,
                options: depths.map { SettingsOption(id: $0, label: $0) }
            )
            settingsDivider
            SettingsPickerRow(
                label: "Session Length",
                icon: "clock",
                selection: $profile.sessionLengthRaw,
                options: sessionLengths
            )
            settingsDivider
            SettingsPickerRow(
                label: "Scripture",
                icon: "text.book.closed",
                selection: $preferences.translation,
                options: [SettingsOption(id: "KJV", label: "KJV"), SettingsOption(id: "WEB", label: "WEB")]
            )
            settingsDivider
            SettingsToggleRow(
                label: "Include Prayer",
                icon: "hands.sparkles",
                isOn: $preferences.includePrayer
            )
        }
    }

    // MARK: - About You

    private var aboutYouSection: some View {
        SettingsSection(title: "About You") {
            SettingsPickerRow(
                label: "Faith Tradition",
                icon: "person.crop.circle",
                selection: $profile.faithTraditionRaw,
                options: faithTraditions
            )
            settingsDivider
            SettingsPickerRow(
                label: "Scripture Familiarity",
                icon: "book.closed",
                selection: $profile.experienceLevelRaw,
                options: scriptureLevels
            )
        }
    }

    // MARK: - Reading Tracker

    private var readingTrackerSection: some View {
        SettingsSection(title: "Reading Tracker") {
            Button {
                showResetConfirm = true
            } label: {
                HStack(spacing: 12) {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(Color.red.opacity(0.75))
                        .frame(width: 28)
                    Text("Reset reading history")
                        .font(.system(size: WaypointTheme.FontSize.body))
                        .foregroundStyle(Color.red.opacity(0.85))
                    Spacer()
                }
                .padding(.horizontal, WaypointTheme.Spacing.s4)
                .padding(.vertical, 14)
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: - Notifications

    private var notificationsSection: some View {
        SettingsSection(title: "Notifications") {
            HStack(spacing: 12) {
                Image(systemName: "bell")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(WaypointTheme.textSecondary.opacity(0.6))
                    .frame(width: 28)
                Text("Daily Reading Reminder")
                    .font(.system(size: WaypointTheme.FontSize.body))
                    .foregroundStyle(WaypointTheme.textPrimary.opacity(0.5))
                Spacer()
                Text("Coming Soon")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(WaypointTheme.textSecondary.opacity(0.7))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        Capsule()
                            .fill(Color.white.opacity(0.55))
                    )
            }
            .padding(.horizontal, WaypointTheme.Spacing.s4)
            .padding(.vertical, 14)
        }
    }

    // MARK: - Helpers

    private var settingsDivider: some View {
        Divider()
            .padding(.leading, WaypointTheme.Spacing.s4 + 28 + 12)
            .opacity(0.25)
    }

    // MARK: - Option lists

    private let tones = ["Gentle & Comforting", "Direct & Clear", "Contemplative"]
    private let depths = ["Brief Moment", "Standard", "Deep Dive"]

    private let sessionLengths: [SettingsOption] = [
        SettingsOption(id: "brief",    label: "Quick"),
        SettingsOption(id: "standard", label: "Standard"),
        SettingsOption(id: "relaxed",  label: "Unhurried"),
    ]

    private let faithTraditions: [SettingsOption] = [
        SettingsOption(id: "catholic",    label: "Catholic"),
        SettingsOption(id: "protestant",  label: "Protestant / Nondenominational"),
        SettingsOption(id: "orthodox",    label: "Orthodox"),
        SettingsOption(id: "exploring",   label: "Exploring / Unsure"),
        SettingsOption(id: "unspecified", label: "Prefer not to say"),
    ]

    private let scriptureLevels: [SettingsOption] = [
        SettingsOption(id: "beginner", label: "Just beginning to explore"),
        SettingsOption(id: "some",     label: "Familiar with some parts"),
        SettingsOption(id: "regular",  label: "Read Scripture regularly"),
        SettingsOption(id: "deep",     label: "Study or teach from Scripture"),
    ]
}

// MARK: - Reusable section container

private struct SettingsSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title.uppercased())
                .font(.system(size: WaypointTheme.FontSize.caption, weight: .semibold))
                .tracking(0.8)
                .foregroundStyle(WaypointTheme.textSecondary.opacity(0.7))
                .padding(.leading, 4)

            VStack(spacing: 0) {
                content()
            }
            .background(
                RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                    .fill(Color.white.opacity(0.48))
                    .shadow(color: .black.opacity(0.04), radius: 6, y: 2)
            )
            .overlay(
                RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                    .strokeBorder(Color.white.opacity(0.6), lineWidth: 0.5)
            )
            .clipShape(RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous))
        }
    }
}

// MARK: - Option model

private struct SettingsOption: Identifiable {
    let id: String
    let label: String
}

// MARK: - Picker row

private struct SettingsPickerRow: View {
    let label: String
    let icon: String
    @Binding var selection: String
    let options: [SettingsOption]

    private var selectedLabel: String {
        options.first { $0.id == selection }?.label ?? selection
    }

    var body: some View {
        Menu {
            ForEach(options) { opt in
                Button {
                    selection = opt.id
                } label: {
                    if opt.id == selection {
                        Label(opt.label, systemImage: "checkmark")
                    } else {
                        Text(opt.label)
                    }
                }
            }
        } label: {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(WaypointTheme.amberDeep.opacity(0.6))
                    .frame(width: 28)
                Text(label)
                    .font(.system(size: WaypointTheme.FontSize.body))
                    .foregroundStyle(WaypointTheme.textPrimary)
                Spacer()
                Text(selectedLabel)
                    .font(.system(size: WaypointTheme.FontSize.bodySmall))
                    .foregroundStyle(WaypointTheme.textSecondary)
                    .lineLimit(1)
                Image(systemName: "chevron.up.chevron.down")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(WaypointTheme.textTertiary)
            }
            .padding(.horizontal, WaypointTheme.Spacing.s4)
            .padding(.vertical, 14)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Toggle row

private struct SettingsToggleRow: View {
    let label: String
    let icon: String
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(WaypointTheme.amberDeep.opacity(0.6))
                .frame(width: 28)
            Toggle(label, isOn: $isOn)
                .font(.system(size: WaypointTheme.FontSize.body))
                .foregroundStyle(WaypointTheme.textPrimary)
                .tint(WaypointTheme.accent)
        }
        .padding(.horizontal, WaypointTheme.Spacing.s4)
        .padding(.vertical, 10)
    }
}
