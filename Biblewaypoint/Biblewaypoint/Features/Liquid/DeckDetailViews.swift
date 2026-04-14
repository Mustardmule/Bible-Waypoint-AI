//
//  DeckDetailViews.swift
//  Biblewaypoint — Full content for home deck story & prayer sheets
//

import SwiftUI

// MARK: - Story (narrative + read in Bible + related)

struct DeckStoryDetailView: View {
    let title: String
    let reference: String
    let narrative: String
    let canOpenInBible: Bool
    let onReadInBible: () -> Void
    let relatedStories: [StoryCard]

    var body: some View {
        VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
            Text(title)
                .font(.system(size: WaypointTheme.FontSize.title, weight: .semibold))
                .foregroundStyle(WaypointTheme.textPrimary)
            Text(reference)
                .font(.system(size: WaypointTheme.FontSize.bodySmall))
                .foregroundStyle(WaypointTheme.textSecondary)
            Text(narrative)
                .font(.custom("Georgia", size: 17))
                .foregroundStyle(WaypointTheme.textPrimary.opacity(0.88))
                .lineSpacing(8)

            if canOpenInBible {
                Button(action: onReadInBible) {
                    HStack(spacing: 6) {
                        Image(systemName: "book.pages")
                            .font(.system(size: 15, weight: .semibold))
                        Text("Read story in Bible")
                            .font(.system(size: 16, weight: .semibold))
                    }
                    .foregroundStyle(WaypointTheme.accent)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, WaypointTheme.Spacing.s2)
                }
                .buttonStyle(.plain)
            } else {
                Text("Open Read or your Bible to explore \(reference).")
                    .font(.system(size: WaypointTheme.FontSize.bodySmall))
                    .foregroundStyle(WaypointTheme.textSecondary)
            }

            if !relatedStories.isEmpty {
                VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s3) {
                    Text("More stories")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(WaypointTheme.textPrimary)
                        .padding(.top, WaypointTheme.Spacing.s2)

                    ForEach(Array(relatedStories.enumerated()), id: \.offset) { _, story in
                        NavigationLink(value: story) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(story.title)
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundStyle(WaypointTheme.textPrimary)
                                    .multilineTextAlignment(.leading)
                                Text(story.tagline)
                                    .font(.system(size: 14, weight: .regular))
                                    .foregroundStyle(WaypointTheme.textSecondary)
                                    .lineLimit(3)
                                    .multilineTextAlignment(.leading)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(WaypointTheme.Spacing.s4)
                            .background(
                                RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                                    .fill(WaypointTheme.whiteGlass.opacity(0.65))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                                    .strokeBorder(WaypointTheme.amberMuted.opacity(0.12), lineWidth: 1)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}

// MARK: - Prayer (single curated prayer for this moment)

struct DeckPrayerDetailView: View {
    let momentTitle: String
    let momentBody: String

    var body: some View {
        VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
            Text(momentTitle)
                .font(.system(size: WaypointTheme.FontSize.title, weight: .semibold))
                .foregroundStyle(WaypointTheme.textPrimary)
            Text(momentBody)
                .font(.custom("Georgia", size: 17))
                .foregroundStyle(WaypointTheme.textPrimary.opacity(0.85))
                .lineSpacing(7)
        }
    }
}

// MARK: - Scripture card (verse + optional full passage)

struct DeckScriptureDetailView: View {
    let title: String
    let bodyText: String
    let reference: String

    private var passage: String {
        VerseSnippets.passageTextExpanded(for: reference)
    }

    private var passageUnavailable: Bool {
        passage.hasPrefix("Open your Bible")
    }

    var body: some View {
        VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
            Text(title)
                .font(.system(size: WaypointTheme.FontSize.title, weight: .semibold))
                .foregroundStyle(WaypointTheme.textPrimary)
            Text("\u{201C}\(bodyText)\u{201D}")
                .font(.custom("Georgia", size: 18))
                .foregroundStyle(WaypointTheme.textPrimary.opacity(0.88))
                .lineSpacing(8)
            Text("— \(reference)")
                .font(.system(size: WaypointTheme.FontSize.bodySmall))
                .foregroundStyle(WaypointTheme.textSecondary)

            if !passageUnavailable {
                VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s3) {
                    Text("Full passage (KJV)")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(WaypointTheme.textPrimary)
                    Text(passage)
                        .font(.custom("Georgia", size: 15))
                        .foregroundStyle(WaypointTheme.textPrimary.opacity(0.92))
                        .lineSpacing(5)
                }
                .padding(.top, WaypointTheme.Spacing.s2)
            }
        }
    }
}

// MARK: - Scripture reference → book + chapter (for Read deep links)

enum ScriptureBookChapterParser {
    static func parse(_ reference: String) -> (bookName: String, chapter: Int)? {
        guard let colonRange = reference.range(of: ":", options: .backwards) else { return nil }
        let bookChapter = String(reference[reference.startIndex..<colonRange.lowerBound]).trimmingCharacters(in: .whitespaces)
        guard let lastSpace = bookChapter.range(of: " ", options: .backwards) else { return nil }
        let bookName = String(bookChapter[bookChapter.startIndex..<lastSpace.lowerBound])
        guard let chapter = Int(String(bookChapter[lastSpace.upperBound...])) else { return nil }
        return (bookName, chapter)
    }
}

// MARK: - Shared scroll content for a MomentCard (deck sheet + favorites)

enum DeckStoryResolver {
    static func resolve(
        title: String,
        preview: String,
        narrative: String,
        reference: String
    ) -> StoryCard {
        if let match = AmbientContent.stories.first(where: { $0.title == title && $0.scriptureRef == reference }) {
            return match
        }
        if let match = AmbientContent.stories.first(where: { $0.title == title }) {
            return match
        }
        return StoryCard(
            title: title,
            tagline: preview,
            narrativeText: narrative,
            scriptureRef: reference,
            semanticTags: []
        )
    }
}

struct MomentCardDetailScrollContent: View {
    let card: MomentCard
    /// User tapped “Read in Bible” on a story card; pass the story’s scripture reference string.
    let onReadInBible: (String) -> Void

    var body: some View {
        Group {
            switch card {
            case .gospel(let s):
                VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
                    Text(s.title)
                        .font(.system(size: WaypointTheme.FontSize.title, weight: .semibold))
                        .foregroundStyle(WaypointTheme.textPrimary)
                    Text(s.reference)
                        .font(.system(size: WaypointTheme.FontSize.bodySmall))
                        .foregroundStyle(WaypointTheme.textSecondary)
                    Text(s.tagline)
                        .font(.custom("Georgia", size: 17))
                        .foregroundStyle(WaypointTheme.textPrimary.opacity(0.88))
                        .lineSpacing(8)
                    Text("Tap the Gospel card on the home deck to read the full story.")
                        .font(.system(size: WaypointTheme.FontSize.bodySmall))
                        .foregroundStyle(WaypointTheme.textSecondary)
                }
            case .scripture(let title, let body, let reference):
                DeckScriptureDetailView(title: title, bodyText: body, reference: reference)
            case .prayer(let title, let body):
                DeckPrayerDetailView(momentTitle: title, momentBody: body)
            case .story(let title, let preview, let narrative, let ref):
                let resolved = DeckStoryResolver.resolve(
                    title: title,
                    preview: preview,
                    narrative: narrative,
                    reference: ref
                )
                DeckStoryDetailView(
                    title: resolved.title,
                    reference: resolved.scriptureRef,
                    narrative: resolved.narrativeText,
                    canOpenInBible: ScriptureBookChapterParser.parse(resolved.scriptureRef) != nil,
                    onReadInBible: { onReadInBible(resolved.scriptureRef) },
                    relatedStories: AmbientContent.relatedStoryCards(for: resolved, limit: 3)
                )
            }
        }
    }
}
