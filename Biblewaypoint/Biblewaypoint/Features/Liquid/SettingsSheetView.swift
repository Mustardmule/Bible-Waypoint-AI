//
//  SettingsSheetView.swift
//  Biblewaypoint
//

import SwiftUI
import SwiftData

struct SettingsSheetView: View {
    @Bindable var preferences: UserPreferences
    let onClose: () -> Void

    private let tones = ["Gentle & Comforting", "Direct & Clear", "Contemplative"]
    private let depths = ["Brief Moment", "Standard", "Deep Dive"]
    private let translations = ["KJV", "WEB"]

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Tone", selection: $preferences.tone) {
                        ForEach(tones, id: \.self) { Text($0).tag($0) }
                    }
                    Picker("Experience Depth", selection: $preferences.experienceDepth) {
                        ForEach(depths, id: \.self) { Text($0).tag($0) }
                    }
                    Picker("Scripture Translation", selection: $preferences.translation) {
                        ForEach(translations, id: \.self) { Text($0).tag($0) }
                    }
                    Toggle("Include Prayer", isOn: $preferences.includePrayer)
                    Toggle("Daily Reminders", isOn: $preferences.dailyReminders)
                }
            }
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done", action: onClose)
                }
            }
        }
    }
}
