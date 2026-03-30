//
//  ClarificationOverlayView.swift
//  Biblewaypoint
//

import SwiftUI

struct ClarificationOverlayView: View {
    let onSelect: (String) -> Void
    let onDismiss: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.35)
                .ignoresSafeArea()
                .onTapGesture(perform: onDismiss)
            VStack(alignment: .leading, spacing: 16) {
                Text("Is this more about fear… or uncertainty?")
                    .font(.title3)
                    .foregroundStyle(.white.opacity(0.95))
                VStack(spacing: 10) {
                    pill("Fear")
                    pill("Uncertainty")
                }
                Divider().background(.white.opacity(0.2))
                Text("Is it about something specific… or everything at once?")
                    .font(.body)
                    .foregroundStyle(.white.opacity(0.85))
                HStack(spacing: 10) {
                    smallPill("Something specific")
                    smallPill("Everything at once")
                }
            }
            .padding(24)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(WaypointTheme.clarificationCard.opacity(0.96))
            )
            .padding(24)
        }
    }

    private func pill(_ title: String) -> some View {
        Button {
            onSelect(title.lowercased())
        } label: {
            Text(title)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(RoundedRectangle(cornerRadius: 18).fill(.white.opacity(0.08)))
                .foregroundStyle(.white.opacity(0.95))
        }
    }

    private func smallPill(_ title: String) -> some View {
        Button {
            onSelect(title.lowercased())
        } label: {
            Text(title)
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(RoundedRectangle(cornerRadius: 14).fill(.white.opacity(0.06)))
                .foregroundStyle(.white.opacity(0.9))
        }
    }
}
