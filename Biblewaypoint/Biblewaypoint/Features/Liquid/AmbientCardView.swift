//
//  AmbientCardView.swift
//  Biblewaypoint — Ambient home surface cards
//

import SwiftUI

// MARK: - Single Card

struct AmbientCardView: View {
    let card: AmbientCard
    let onTap: (AmbientCard) -> Void

    var body: some View {
        Button {
            onTap(card)
        } label: {
            HStack(spacing: WaypointTheme.Spacing.s3) {
                Image(systemName: card.icon)
                    .font(.system(size: WaypointTheme.FontSize.headline, weight: .light))
                    .foregroundStyle(WaypointTheme.amberDeep.opacity(0.7))
                    .frame(width: 36, height: 36)

                VStack(alignment: .leading, spacing: 3) {
                    Text(card.title)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(WaypointTheme.textPrimary)
                        .lineLimit(1)
                    Text(card.subtitle)
                        .font(.caption)
                        .foregroundStyle(WaypointTheme.textSecondary)
                        .lineLimit(2)
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(WaypointTheme.amberMuted.opacity(0.4))
            }
            .padding(.horizontal, WaypointTheme.Spacing.s4)
            .padding(.vertical, WaypointTheme.Spacing.s3)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                .ultraThinMaterial,
                in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
            )
            .shadow(color: .black.opacity(0.06), radius: 2, y: 1)
            .contentShape(RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Card Stack (the full section shown on home)

struct AmbientCardStackView: View {
    let cards: [AmbientCard]
    let onTap: (AmbientCard) -> Void

    var body: some View {
        if !cards.isEmpty {
            VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s3) {
                Text("Prepared for you")
                    .font(.system(size: WaypointTheme.FontSize.caption, weight: .medium))
                    .foregroundStyle(WaypointTheme.amberMuted.opacity(0.5))
                    .padding(.bottom, 2)

                ForEach(cards) { card in
                    AmbientCardView(card: card, onTap: onTap)
                }
            }
        }
    }
}
