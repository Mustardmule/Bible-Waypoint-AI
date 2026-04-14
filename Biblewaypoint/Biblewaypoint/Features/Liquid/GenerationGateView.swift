//
//  GenerationGateView.swift
//  Biblewaypoint — Loading state
//

import SwiftUI

struct GenerationGateView: View {
    var body: some View {
        VStack(spacing: WaypointTheme.Spacing.s6) {
            Spacer(minLength: 0)

            ProgressView()
                .tint(WaypointTheme.sendButton)
                .scaleEffect(1.15)
            Text("Finding something meaningful for you…")
                .font(.body.weight(.medium))
                .foregroundStyle(WaypointTheme.textSecondary)
                .multilineTextAlignment(.center)

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, WaypointTheme.Spacing.s6)
    }
}
