//
//  ExperienceSurfaceView.swift
//

import SwiftUI

struct ExperienceSurfaceView: View {
    let model: ExperienceModel
    let onScriptureTap: () -> Void
    var onSaveFavorite: () -> Void = {}
    var isFavorite: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
            ForEach(Array(model.blocks.enumerated()), id: \.offset) { _, block in
                blockView(block)
            }

            HStack(spacing: 28) {
                actionCircle(icon: "headphones", label: "Listen")
                actionCircle(icon: "book", label: "Journal")
                Button(action: onSaveFavorite) {
                    VStack(spacing: WaypointTheme.Spacing.s2) {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .font(.system(size: WaypointTheme.FontSize.body, weight: .light))
                            .foregroundStyle(isFavorite ? WaypointTheme.accent : WaypointTheme.amberDeep.opacity(0.75))
                            .frame(width: 48, height: 48)
                            .background(.ultraThinMaterial, in: Circle())
                        Text("Save")
                            .font(.caption)
                            .foregroundStyle(isFavorite ? WaypointTheme.accent : WaypointTheme.amberDeep.opacity(0.75))
                    }
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isFavorite ? "Remove from favorites" : "Save to favorites")
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, WaypointTheme.Spacing.s2)
        }
        .padding(.horizontal, WaypointTheme.Spacing.s6)
        .padding(.bottom, WaypointTheme.Spacing.s8)
    }

    @ViewBuilder
    private func blockView(_ block: ExperienceBlock) -> some View {
        switch block {
        case .headline(let text):
            Text(text)
                .font(.system(size: WaypointTheme.FontSize.title, weight: .semibold))
                .foregroundStyle(WaypointTheme.textPrimary)
                .multilineTextAlignment(.leading)
                .padding(.top, WaypointTheme.Spacing.s2)

        case .tagline(let text):
            Text(text)
                .font(.system(size: WaypointTheme.FontSize.body, weight: .regular))
                .foregroundStyle(WaypointTheme.textSecondary)
                .multilineTextAlignment(.leading)

        case .reflection(let text):
            Text(text)
                .font(.system(size: WaypointTheme.FontSize.conversationReflection, weight: .regular, design: .default))
                .italic()
                .kerning(-0.44)
                .foregroundStyle(WaypointTheme.textPrimary.opacity(0.78))
                .padding(.top, WaypointTheme.Spacing.s2)

        case .verse(let reference, let text):
            Button(action: onScriptureTap) {
                VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s3) {
                    HStack(alignment: .firstTextBaseline) {
                        Text("\u{201C}\(text)\u{201D}")
                            .font(.custom("Georgia", size: WaypointTheme.FontSize.conversationScripture))
                            .foregroundStyle(WaypointTheme.textPrimary.opacity(0.92))
                            .multilineTextAlignment(.leading)
                        Spacer(minLength: WaypointTheme.Spacing.s2)
                        Image(systemName: "book")
                            .foregroundStyle(WaypointTheme.amberMuted.opacity(0.5))
                    }
                    Text("— \(reference)")
                        .font(.system(size: WaypointTheme.FontSize.conversationReference, weight: .regular))
                        .foregroundStyle(WaypointTheme.textSecondary)
                    Text("Tap to read more")
                        .font(.system(size: WaypointTheme.FontSize.caption, weight: .regular))
                        .foregroundStyle(WaypointTheme.textSecondary.opacity(0.8))
                }
                .padding(WaypointTheme.Spacing.s4)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous))
            }
            .buttonStyle(.plain)

        case .prayer(let text):
            Text(text)
                .font(.system(size: WaypointTheme.FontSize.conversationBody, weight: .regular))
                .foregroundStyle(WaypointTheme.textPrimary.opacity(0.82))

        case .nextAction(let text):
            Text(text)
                .font(.system(size: WaypointTheme.FontSize.conversationBody, weight: .regular))
                .foregroundStyle(WaypointTheme.textPrimary.opacity(0.9))
                .padding(WaypointTheme.Spacing.s4)
                .frame(maxWidth: .infinity)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous))
        }
    }

    private func actionCircle(icon: String, label: String) -> some View {
        VStack(spacing: WaypointTheme.Spacing.s2) {
            Image(systemName: icon)
                .font(.system(size: WaypointTheme.FontSize.body, weight: .light))
                .foregroundStyle(WaypointTheme.amberDeep.opacity(0.75))
                .frame(width: 48, height: 48)
                .background(.ultraThinMaterial, in: Circle())
            Text(label)
                .font(.caption)
                .foregroundStyle(WaypointTheme.amberDeep.opacity(0.75))
        }
    }
}
