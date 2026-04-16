//
//  BackgroundLayer.swift
//  Biblewaypoint
//

import SwiftUI

struct BackgroundLayer: View {
    var body: some View {
        Image("PeacefulMountainsBackground")
            .resizable()
            .scaledToFill()
            .frame(minWidth: 0, minHeight: 0)
            .ignoresSafeArea()
    }
}
