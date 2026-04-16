//
//  BiblewaypointApp.swift
//  Biblewaypoint
//

import CoreText
import SwiftUI
import SwiftData

@main
struct BiblewaypointApp: App {

    init() {
        Self.registerBundleFonts()
    }

    /// Registers fonts stored in subdirectories (UIAppFonts only scans the bundle root).
    private static func registerBundleFonts() {
        let fontNames = ["CrimsonPro-Variable.ttf"]
        for name in fontNames {
            guard let url = Bundle.main.url(forResource: name, withExtension: nil,
                                            subdirectory: "Resources/Fonts") else { continue }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            UserPreferences.self,
            WaypointUserProfile.self,
            MomentRecord.self,
            FavoriteItem.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            // Migration failed (e.g. schema changed) — destroy the store and start fresh.
            // User will be asked to re-onboard. Preferable to a hard crash.
            let storeURL = modelConfiguration.url
            do {
                try FileManager.default.removeItem(at: storeURL)
                return try ModelContainer(for: schema, configurations: [modelConfiguration])
            } catch {
                fatalError("Could not create ModelContainer even after store reset: \(error)")
            }
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
