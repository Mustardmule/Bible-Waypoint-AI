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
        }
        .ignoresSafeArea()
    }
}
