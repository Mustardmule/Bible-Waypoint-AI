//
//  BackgroundLayer.swift
//  Biblewaypoint
//

import SwiftUI

struct BackgroundLayer: View {
    var body: some View {
        ZStack {
            WaypointTheme.amberBackgroundGradient
            Image("PeacefulMountainsBackground")
                .resizable()
                .scaledToFill()
                .opacity(0.40)
            LinearGradient(
                colors: [
                    Color.clear,
                    Color(red: 1.0, green: 0.984, blue: 0.922).opacity(0.2),
                    Color(red: 0.996, green: 0.953, blue: 0.776).opacity(0.6),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
        .ignoresSafeArea()
    }
}
