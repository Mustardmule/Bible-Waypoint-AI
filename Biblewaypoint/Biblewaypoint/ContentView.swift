//
//  ContentView.swift
//  Biblewaypoint
//

import SwiftData
import SwiftUI

struct ContentView: View {
    var body: some View {
        LiquidRootView()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [UserPreferences.self, WaypointUserProfile.self, MomentRecord.self, FavoriteItem.self], inMemory: true)
}

