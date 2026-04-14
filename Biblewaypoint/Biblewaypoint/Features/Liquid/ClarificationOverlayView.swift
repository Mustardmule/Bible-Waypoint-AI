//
//  ClarificationOverlayView.swift
//  Biblewaypoint — V3 FM-generated open question + optional detail
//

import SwiftUI

struct ClarificationOverlayView: View {
    let question: String
    let onContinue: (String) -> Void
    let onDismiss: () -> Void

    @State private var detail: String = ""
    @FocusState private var focused: Bool

    var body: some View {
        ZStack {
            Color.black.opacity(0.35)
                .ignoresSafeArea()
                .onTapGesture(perform: onDismiss)
            VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
                Text(question)
                    .font(.title3.weight(.medium))
                    .foregroundStyle(.white.opacity(0.96))
                    .fixedSize(horizontal: false, vertical: true)

                TextField("Add a few words (optional)", text: $detail, axis: .vertical)
                    .lineLimit(2...5)
                    .padding(WaypointTheme.Spacing.s4)
                    .background(RoundedRectangle(cornerRadius: 14).fill(.white.opacity(0.12)))
                    .foregroundStyle(.white.opacity(0.95))
                    .focused($focused)

                HStack(spacing: 12) {
                    Button("Not now") {
                        onDismiss()
                    }
                    .foregroundStyle(.white.opacity(0.75))

                    Spacer(minLength: 8)

                    Button {
                        onContinue(detail)
                    } label: {
                        Text("Continue")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .background(Capsule().fill(WaypointTheme.accent))
                    }
                }
            }
            .padding(24)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(WaypointTheme.clarificationCard.opacity(0.96))
            )
            .padding(24)
        }
        .onAppear { focused = true }
    }
}
