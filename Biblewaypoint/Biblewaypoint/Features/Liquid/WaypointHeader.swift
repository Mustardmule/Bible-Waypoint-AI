//
//  WaypointHeader.swift
//  Biblewaypoint
//

import SwiftUI

struct WaypointHeader: View {
    let onMenu: () -> Void
    let onRead: () -> Void
    let onSettings: () -> Void

    private let iconColor = WaypointTheme.amberDeep.opacity(0.75)

    var body: some View {
        HStack {
            Button(action: onMenu) {
                Image(systemName: "line.3.horizontal")
                    .font(.system(size: 18, weight: .light))
                    .foregroundStyle(iconColor)
            }
            .accessibilityLabel("History")
            Spacer()
            HStack(spacing: 8) {
                Image(systemName: "location.north.circle")
                    .font(.system(size: 18, weight: .light))
                    .foregroundStyle(iconColor)
                Text("Waypoint")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(WaypointTheme.amberDeep.opacity(0.8))
            }
            Spacer()
            HStack(spacing: 12) {
                Button(action: onRead) {
                    Image(systemName: "book")
                        .font(.system(size: 18, weight: .light))
                        .foregroundStyle(iconColor)
                }
                .accessibilityLabel("Read Bible")
                Button(action: onSettings) {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(iconColor)
                }
                .accessibilityLabel("Settings")
            }
        }
        .padding(.horizontal, WaypointTheme.Spacing.s6)
        .padding(.top, WaypointTheme.Spacing.s3)
        .padding(.bottom, WaypointTheme.Spacing.s3)
    }
}
