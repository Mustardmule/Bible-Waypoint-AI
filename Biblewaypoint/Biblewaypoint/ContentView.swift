//
//  ContentView.swift
//  Biblewaypoint
//

import SwiftData
import SwiftUI

#if DEBUG
/// Set to `false` when you do not need to see the launch screen on every run.
/// While `true`, the launch overlay is shown on each cold start and `hasSeenLaunchScreen` is not updated.
private enum LaunchScreenTesting {
    static let alwaysShowOnLaunch = true
}
#endif

struct ContentView: View {
    private static let launchScreenSeenKey = "hasSeenLaunchScreen"

    @AppStorage(Self.launchScreenSeenKey) private var hasSeenLaunchScreen = false
    /// Set synchronously so the first frame already shows the splash when needed (avoids a flash of main UI).
    @State private var showLaunchOverlay: Bool = {
        #if DEBUG
        if LaunchScreenTesting.alwaysShowOnLaunch { return true }
        #endif
        return !UserDefaults.standard.bool(forKey: Self.launchScreenSeenKey)
    }()

    var body: some View {
        ZStack {
            LiquidRootView()
            if showLaunchOverlay {
                LaunchScreenView {
                    #if DEBUG
                    if !LaunchScreenTesting.alwaysShowOnLaunch {
                        hasSeenLaunchScreen = true
                    }
                    #else
                    hasSeenLaunchScreen = true
                    #endif
                    showLaunchOverlay = false
                }
                .zIndex(100)
                .transition(.opacity)
            }
        }
        .background(Color("LaunchBackground"))
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [UserPreferences.self, WaypointUserProfile.self, MomentRecord.self, FavoriteItem.self], inMemory: true)
}

