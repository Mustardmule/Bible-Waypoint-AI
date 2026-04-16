//
//  FavoritesSheetView.swift
//  Biblewaypoint — saved deck cards, moments, and scripture chapters
//

import SwiftData
import SwiftUI

struct FavoritesSheetView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \FavoriteItem.createdAt, order: .reverse) private var items: [FavoriteItem]

    let onSelect: (FavoriteDestination) -> Void
    let onClose: () -> Void

    var body: some View {
        NavigationStack {
            ZStack {
                WaypointTheme.amberBackgroundGradient
                    .ignoresSafeArea()

                if items.isEmpty {
                    emptyState
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s6) {
                            Text("Verses, stories, prayers, and moments you’ve saved. Tap to open.")
                                .font(.system(size: 14, weight: .regular))
                                .foregroundStyle(WaypointTheme.textSecondary)
                                .fixedSize(horizontal: false, vertical: true)

                            ForEach(items) { item in
                                favoriteRow(item)
                            }
                        }
                        .padding(.horizontal, WaypointTheme.Spacing.s6)
                        .padding(.vertical, WaypointTheme.Spacing.s4)
                        .padding(.bottom, WaypointTheme.Spacing.s8)
                    }
                    .scrollIndicators(.hidden)
                }
            }
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done", action: onClose)
                        .fontWeight(.semibold)
                        .foregroundStyle(WaypointTheme.accent)
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: WaypointTheme.Spacing.s4) {
            Image(systemName: "heart")
                .font(.system(size: 40, weight: .ultraLight))
                .foregroundStyle(WaypointTheme.amberDeep.opacity(0.45))
            Text("Nothing saved yet")
                .font(.custom("Georgia", size: 22))
                .fontWeight(.semibold)
                .foregroundStyle(WaypointTheme.textPrimary)
            Text("Tap Save on a home card, your moment, or a Bible chapter to keep it here.")
                .font(.system(size: 15, weight: .regular))
                .foregroundStyle(WaypointTheme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, WaypointTheme.Spacing.s4)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(WaypointTheme.Spacing.s6)
    }

    private func favoriteRow(_ item: FavoriteItem) -> some View {
        Button {
            if let dest = item.resolveDestination() {
                onSelect(dest)
            }
        } label: {
            HStack(alignment: .top, spacing: WaypointTheme.Spacing.s3) {
                Image(systemName: badgeIcon(for: item.kind))
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(WaypointTheme.amberDeep.opacity(0.55))
                    .frame(width: 28, alignment: .center)

                VStack(alignment: .leading, spacing: 6) {
                    Text(item.title)
                        .font(.custom("Georgia", size: 17))
                        .fontWeight(.semibold)
                        .foregroundStyle(WaypointTheme.textPrimary)
                        .multilineTextAlignment(.leading)
                    if !item.subtitle.isEmpty {
                        Text(item.subtitle)
                            .font(.system(size: 14, weight: .regular))
                            .foregroundStyle(WaypointTheme.textSecondary)
                            .lineLimit(3)
                            .multilineTextAlignment(.leading)
                    }
                    Text(kindLabel(for: item.kind))
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(WaypointTheme.textTertiary)
                }
                Spacer(minLength: 0)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(WaypointTheme.Spacing.s4)
            .background {
                RoundedRectangle(cornerRadius: WaypointTheme.Radius.large, style: .continuous)
                    .fill(WaypointTheme.whiteGlass.opacity(0.88))
                    .overlay(
                        RoundedRectangle(cornerRadius: WaypointTheme.Radius.large, style: .continuous)
                            .strokeBorder(WaypointTheme.amberMuted.opacity(0.18), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 3)
            }
        }
        .buttonStyle(.plain)
        .contextMenu {
            Button(role: .destructive) {
                modelContext.delete(item)
            } label: {
                Label("Remove", systemImage: "trash")
            }
        }
    }

    private func badgeIcon(for kind: String) -> String {
        guard let k = FavoriteKind(rawValue: kind) else { return "heart" }
        switch k {
        case .deckGospel: return "sparkles"
        case .deckScripture: return "text.book.closed"
        case .deckPrayer: return "hands.sparkles"
        case .deckStory: return "book.closed"
        case .deckSeasonal: return "leaf"
        case .experienceMoment: return "text.quote"
        case .scriptureChapter: return "book.pages"
        case .scriptureHighlight: return "highlighter"
        }
    }

    private func kindLabel(for kind: String) -> String {
        guard let k = FavoriteKind(rawValue: kind) else { return "Saved" }
        switch k {
        case .deckGospel: return "Gospel story"
        case .deckScripture: return "Scripture"
        case .deckPrayer: return "Prayer"
        case .deckStory: return "Story"
        case .deckSeasonal: return "Seasonal"
        case .experienceMoment: return "Moment"
        case .scriptureChapter: return "Bible"
        case .scriptureHighlight: return "Highlight"
        }
    }
}

