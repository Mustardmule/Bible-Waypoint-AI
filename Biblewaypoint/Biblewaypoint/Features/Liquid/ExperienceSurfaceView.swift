//
//  ExperienceSurfaceView.swift
//  Biblewaypoint
//

import SwiftUI

struct ExperienceSurfaceView: View {
    let model: ExperienceModel
    let onScriptureTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
            Text(model.reflection)
                .font(.title3)
                .italic()
                .foregroundStyle(WaypointTheme.textPrimary.opacity(0.78))
                .padding(.top, WaypointTheme.Spacing.s2)

            Button(action: onScriptureTap) {
                VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s3) {
                    HStack(alignment: .firstTextBaseline) {
                        Text("\u{201C}\(model.scriptureText)\u{201D}")
                            .font(.custom("Georgia", size: WaypointTheme.FontSize.headline))
                            .foregroundStyle(WaypointTheme.textPrimary.opacity(0.92))
                            .multilineTextAlignment(.leading)
                        Spacer(minLength: WaypointTheme.Spacing.s2)
                        Image(systemName: "book")
                            .foregroundStyle(WaypointTheme.amberMuted.opacity(0.5))
                    }
                    Text("— \(model.scriptureReference)")
                        .font(.subheadline)
                        .foregroundStyle(WaypointTheme.textSecondary)
                    Text("Tap to read more")
                        .font(.caption)
                        .foregroundStyle(WaypointTheme.textSecondary.opacity(0.8))
                }
                .padding(WaypointTheme.Spacing.s4)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous))
            }
            .buttonStyle(.plain)

            if !model.prayer.isEmpty {
                Text(model.prayer)
                    .font(.body)
                    .foregroundStyle(WaypointTheme.textPrimary.opacity(0.82))
            }

            Text(model.actionStep)
                .font(.body)
                .foregroundStyle(WaypointTheme.textPrimary.opacity(0.9))
                .padding(WaypointTheme.Spacing.s4)
                .frame(maxWidth: .infinity)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous))

            HStack(spacing: 28) {
                actionCircle(icon: "headphones", label: "Listen")
                actionCircle(icon: "book", label: "Journal")
                actionCircle(icon: "heart", label: "Save")
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, WaypointTheme.Spacing.s2)
        }
        .padding(.horizontal, WaypointTheme.Spacing.s6)
        .padding(.bottom, WaypointTheme.Spacing.s8)
    }

    private func actionCircle(icon: String, label: String) -> some View {
        VStack(spacing: WaypointTheme.Spacing.s2) {
            Image(systemName: icon)
                .font(.system(size: WaypointTheme.FontSize.headline, weight: .light))
                .foregroundStyle(WaypointTheme.amberDeep.opacity(0.75))
                .frame(width: 52, height: 52)
                .background(.ultraThinMaterial, in: Circle())
            Text(label)
                .font(.caption)
                .foregroundStyle(WaypointTheme.amberDeep.opacity(0.75))
        }
    }
}
