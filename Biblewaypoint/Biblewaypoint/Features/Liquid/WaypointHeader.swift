//
//  WaypointHeader.swift
//  Biblewaypoint
//

import SwiftUI

struct WaypointHeader: View {
    let onMenu: () -> Void
    let onTracker: () -> Void
    let onRead: () -> Void
    let onSettings: () -> Void

    private let iconColor = WaypointTheme.amberDeep.opacity(0.75)

    var body: some View {
        HStack {
            HStack(spacing: 14) {
                Button(action: onMenu) {
                    Image(systemName: "heart")
                        .font(.system(size: 18, weight: .light))
                        .foregroundStyle(iconColor)
                }
                .accessibilityLabel("Favorites")

                Button(action: onTracker) {
                    Image(systemName: "calendar")
                        .font(.system(size: 17, weight: .light))
                        .foregroundStyle(iconColor)
                }
                .accessibilityLabel("Reading Tracker")
            }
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
