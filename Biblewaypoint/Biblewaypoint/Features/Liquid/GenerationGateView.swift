//
//  GenerationGateView.swift
//  Biblewaypoint — Single-screen staged loading (copy tracks `GenerationStage`)
//

import SwiftUI

struct GenerationGateView: View {
    var stage: GenerationStage

    var body: some View {
        VStack(spacing: WaypointTheme.Spacing.s6) {
            Spacer(minLength: 0)

            ProgressView()
                .tint(WaypointTheme.sendButton)
                .scaleEffect(1.15)
            Text(stage.loadingStatusLine)
                .font(.body.weight(.medium))
                .foregroundStyle(WaypointTheme.textSecondary)
                .multilineTextAlignment(.center)
                .contentTransition(.opacity)
                .animation(.easeInOut(duration: 0.35), value: stage)

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, WaypointTheme.Spacing.s6)
    }
}
