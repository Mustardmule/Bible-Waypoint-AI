//
//  MomentDeckView.swift
//  Biblewaypoint — Home card carousel
//

import SwiftUI
import UIKit

// MARK: - Moment Card Model

enum MomentCard: Identifiable, Equatable {
    case gospel(GospelStory)
    case scripture(title: String, body: String, reference: String)
    case prayer(title: String, body: String)
    case story(title: String, preview: String, narrativeText: String, reference: String)

    var id: String {
        switch self {
        case .gospel(let s):           return "gospel_\(s.id)"
        case .scripture(let t, _, _): return "scripture_\(t)"
        case .prayer(let t, _):       return "prayer_\(t)"
        case .story(let t, _, _, _):  return "story_\(t)"
        }
    }

    var typeLabel: String {
        switch self {
        case .gospel:    return "Gospel"
        case .scripture: return "Scripture"
        case .prayer:    return "Prayer"
        case .story:     return "Story"
        }
    }

    var typeIcon: String {
        switch self {
        case .gospel:    return "sparkles"
        case .scripture: return "text.book.closed"
        case .prayer:    return "hands.sparkles"
        case .story:     return "book.closed"
        }
    }

    var title: String {
        switch self {
        case .gospel(let s):           return s.title
        case .scripture(let t, _, _): return t
        case .prayer(let t, _):       return t
        case .story(let t, _, _, _):  return t
        }
    }

    var preview: String {
        switch self {
        case .gospel(let s):             return s.tagline
        case .scripture(_, let b, _):   return b
        case .prayer(_, let b):         return b
        case .story(_, let p, _, _):    return p
        }
    }

    var reference: String? {
        switch self {
        case .gospel(let s):           return s.reference
        case .scripture(_, _, let r): return r
        case .prayer:                  return nil
        case .story(_, _, _, let r):  return r
        }
    }
}

// MARK: - Deck View

struct MomentDeckView: View {
    let greeting: String
    let subtitle: String
    let cards: [MomentCard]
    let onOpenGospel: (GospelStory) -> Void
    /// Opens the detail sheet for scripture / prayer / story at this index (linear prev/next in sheet).
    let onOpenDeckDetail: (Int) -> Void
    /// Dedupe keys / card ids present in SwiftData favorites (see `MomentCard.id`).
    let favoriteIds: Set<String>
    let onToggleFavorite: (MomentCard) -> Void
    let onSkip: (MomentCard) -> Void

    @State private var currentIndex: Int = 0

    /// ~50–58% of screen height (reference: card is the hero, not taller than ~60%).
    private var deckHeight: CGFloat {
        let h = UIScreen.main.bounds.height
        return min(max(h * 0.56, 400), 520)
    }

    var body: some View {
        VStack(alignment: .center, spacing: WaypointTheme.Spacing.s4) {

            // Greeting — serif headline (bold), sans subhead (reference)
            VStack(alignment: .center, spacing: 8) {
                Text(greeting)
                    .font(.custom("Georgia", size: 34))
                    .fontWeight(.bold)
                    .foregroundStyle(WaypointTheme.textPrimary)
                    .multilineTextAlignment(.center)
                Text(subtitle)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundStyle(WaypointTheme.textSecondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, WaypointTheme.Spacing.s6)

            if cards.isEmpty {
                loadingSkeleton
            } else {
                cardStack
            }
        }
    }

    // MARK: - Card Stack (TabView + custom page dots below)

    private var cardStack: some View {
        VStack(spacing: WaypointTheme.Spacing.s3) {
            TabView(selection: $currentIndex) {
                ForEach(Array(cards.enumerated()), id: \.element.id) { index, card in
                    MomentCardView(
                        card: card,
                        cardHeight: deckHeight,
                        isSaved: favoriteIds.contains(card.id),
                        onTap: { handleTap(card, deckIndex: index) },
                        onFloatingAdvance: {
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.82)) {
                                if currentIndex < cards.count - 1 {
                                    currentIndex += 1
                                } else {
                                    handleTap(card, deckIndex: index)
                                }
                            }
                        },
                        onSave: {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                                onToggleFavorite(card)
                            }
                        },
                        onSkip: {
                            onSkip(card)
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                                if currentIndex < cards.count - 1 {
                                    currentIndex += 1
                                }
                            }
                        }
                    )
                    .tag(index)
                    .padding(.horizontal, WaypointTheme.ScreenEdge.horizontal)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: deckHeight)

            pageIndicators
                .padding(.top, 4)

            Text("Swipe to explore · Save what resonates · Skip what doesn't")
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(WaypointTheme.amberDeep.opacity(0.55))
                .multilineTextAlignment(.center)
                .padding(.horizontal, WaypointTheme.Spacing.s6)
        }
    }

    private var pageIndicators: some View {
        HStack(spacing: 6) {
            ForEach(0..<cards.count, id: \.self) { i in
                if i == currentIndex {
                    Capsule()
                        .fill(WaypointTheme.amberDeep.opacity(0.55))
                        .frame(width: 22, height: 6)
                } else {
                    Circle()
                        .fill(WaypointTheme.amberMuted.opacity(0.35))
                        .frame(width: 6, height: 6)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Page \(currentIndex + 1) of \(cards.count)")
    }

    // MARK: - Loading skeleton

    private var loadingSkeleton: some View {
        RoundedRectangle(cornerRadius: WaypointTheme.Radius.large, style: .continuous)
            .fill(WaypointTheme.whiteGlass)
            .frame(maxWidth: .infinity)
            .frame(height: deckHeight)
            .shimmer()
            .padding(.horizontal, WaypointTheme.ScreenEdge.horizontal)
    }

    // MARK: - Routing

    private func handleTap(_ card: MomentCard, deckIndex: Int) {
        switch card {
        case .gospel(let story):
            onOpenGospel(story)
        case .scripture, .prayer, .story:
            onOpenDeckDetail(deckIndex)
        }
    }
}

// MARK: - Individual Card

private struct MomentCardView: View {
    let card: MomentCard
    let cardHeight: CGFloat
    let isSaved: Bool
    let onTap: () -> Void
    /// Right-edge chevron: advance carousel, or open when on last card.
    let onFloatingAdvance: () -> Void
    let onSave: () -> Void
    let onSkip: () -> Void

    /// Upper card region (divider + action row stay ~100pt at bottom).
    private var tapAreaHeight: CGFloat {
        max(cardHeight - 100, 120)
    }

    /// High enough that the frame+clipped constraint does the real bounding,
    /// but still produces "…" rather than a hard clip when content is very long.
    private var previewLineLimit: Int { 20 }

    var body: some View {
        ZStack(alignment: .trailing) {
            VStack(alignment: .leading, spacing: 0) {

                // Tappable main body (opens gospel / deck detail) — fill upper card so empty area taps count
                VStack(alignment: .leading, spacing: 14) {

                    // Badge — top center (reference layout)
                    HStack {
                        Spacer(minLength: 0)
                        HStack(spacing: 5) {
                            Image(systemName: card.typeIcon)
                                .font(.system(size: 11, weight: .medium))
                            Text(card.typeLabel)
                                .font(.system(size: 12, weight: .semibold))
                        }
                        .foregroundStyle(badgeForeground)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(badgeBackground, in: Capsule())
                        Spacer(minLength: 0)
                    }

                    // Title — serif, large bold (reference)
                    Text(card.title)
                        .font(.custom("Georgia", size: 28))
                        .fontWeight(.bold)
                        .foregroundStyle(WaypointTheme.textPrimary)
                        .multilineTextAlignment(.leading)
                        .lineLimit(3)
                        .truncationMode(.tail)
                        .minimumScaleFactor(0.88)

                    // Body — truncated on the card; full text in the detail sheet
                    Text(card.preview)
                        .font(bodyFont)
                        .foregroundStyle(bodyTextColor)
                        .lineSpacing(8)
                        .multilineTextAlignment(.leading)
                        .lineLimit(previewLineLimit)
                        .truncationMode(.tail)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    // Reference
                    if let ref = card.reference {
                        Text("— \(ref)")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundStyle(WaypointTheme.textSecondary)
                            .padding(.top, 4)
                            .lineLimit(2)
                            .truncationMode(.tail)
                    }

                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 22)
                .padding(.top, 20)
                .padding(.bottom, 12)
                .frame(maxWidth: .infinity, minHeight: tapAreaHeight, maxHeight: tapAreaHeight, alignment: .topLeading)
                .clipped()
                .contentShape(Rectangle())
                .onTapGesture(perform: onTap)

                // Divider
                Rectangle()
                    .fill(Color.black.opacity(0.08))
                    .frame(height: 1)
                    .padding(.horizontal, 12)

                // Action row
                HStack(spacing: 0) {
                    Button(action: onSkip) {
                        HStack(spacing: 5) {
                            Image(systemName: "xmark")
                                .font(.system(size: 12, weight: .medium))
                            Text("Skip")
                                .font(.system(size: 14, weight: .medium))
                        }
                        .foregroundStyle(WaypointTheme.textSecondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                    }
                    .buttonStyle(.plain)

                    Text("Tap to open")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(WaypointTheme.textSecondary.opacity(0.95))
                        .frame(maxWidth: .infinity)

                    Button(action: onSave) {
                        HStack(spacing: 5) {
                            Image(systemName: isSaved ? "heart.fill" : "heart")
                                .font(.system(size: 12, weight: .medium))
                            Text("Save")
                                .font(.system(size: 14, weight: .medium))
                        }
                        .foregroundStyle(isSaved ? WaypointTheme.accent : WaypointTheme.textSecondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                    }
                    .buttonStyle(.plain)
                }
            }
            .frame(maxWidth: .infinity, minHeight: cardHeight, maxHeight: cardHeight, alignment: .top)
            .background(cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: WaypointTheme.Radius.large, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: WaypointTheme.Radius.large, style: .continuous)
                    .strokeBorder(borderColor, lineWidth: 1)
            )
            .shadow(color: shadowColor, radius: 14, x: 0, y: 5)

            // Floating white circle — vertical center of card edge (reference)
            Button(action: onFloatingAdvance) {
                Image(systemName: "chevron.right")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(WaypointTheme.amberDeep.opacity(0.85))
                    .frame(width: 40, height: 40)
                    .background(
                        Circle()
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.12), radius: 6, x: 0, y: 2)
                    )
            }
            .buttonStyle(.plain)
            .padding(.trailing, 6)
            .accessibilityLabel("Next moment")
        }
    }

    private var bodyFont: Font {
        switch card {
        case .gospel:
            return .system(size: 17, weight: .regular)
        case .scripture:
            return .custom("Georgia", size: 17)
        default:
            return .system(size: 16, weight: .regular)
        }
    }

    private var bodyTextColor: Color {
        switch card {
        case .gospel:
            return Color(red: 0.275, green: 0.098, blue: 0.004).opacity(0.88)
        case .scripture:
            return WaypointTheme.textPrimary.opacity(0.92)
        default:
            return WaypointTheme.textPrimary.opacity(0.88)
        }
    }

    @ViewBuilder
    private var cardBackground: some View {
        switch card {
        case .gospel:
            LinearGradient(
                colors: [
                    Color(red: 0.99, green: 0.97, blue: 0.90),
                    Color(red: 0.97, green: 0.94, blue: 0.82),
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        default:
            cardFill
        }
    }

    // MARK: Per-type colors — all light

    private var cardFill: Color {
        switch card {
        case .gospel:    return Color(red: 0.98, green: 0.95, blue: 0.82)
        case .scripture: return Color(red: 0.93, green: 0.96, blue: 1.00)
        case .prayer:    return Color(red: 0.95, green: 0.93, blue: 0.99)
        case .story:     return Color(red: 0.97, green: 0.95, blue: 0.91)
        }
    }

    private var borderColor: Color {
        switch card {
        case .gospel:    return Color(red: 0.85, green: 0.75, blue: 0.40).opacity(0.35)
        case .scripture: return Color.blue.opacity(0.10)
        case .prayer:    return Color.purple.opacity(0.10)
        case .story:     return WaypointTheme.amberMuted.opacity(0.12)
        }
    }

    private var shadowColor: Color {
        switch card {
        case .gospel: return Color(red: 0.70, green: 0.55, blue: 0.20).opacity(0.18)
        default:      return Color.black.opacity(0.07)
        }
    }

    private var badgeForeground: Color {
        switch card {
        case .gospel:    return Color(red: 0.55, green: 0.38, blue: 0.05)
        case .scripture: return Color(red: 0.15, green: 0.35, blue: 0.65)
        case .prayer:    return Color(red: 0.40, green: 0.25, blue: 0.65)
        case .story:     return WaypointTheme.amberDeep
        }
    }

    private var badgeBackground: Color {
        switch card {
        case .gospel:    return Color(red: 0.90, green: 0.78, blue: 0.30).opacity(0.25)
        case .scripture: return Color.blue.opacity(0.10)
        case .prayer:    return Color.purple.opacity(0.10)
        case .story:     return WaypointTheme.amberDeep.opacity(0.08)
        }
    }
}

// MARK: - Shimmer

private struct ShimmerModifier: ViewModifier {
    @State private var phase: CGFloat = 0
    func body(content: Content) -> some View {
        content
            .overlay(
                LinearGradient(
                    colors: [.clear, Color.white.opacity(0.35), .clear],
                    startPoint: .init(x: phase - 0.3, y: 0),
                    endPoint: .init(x: phase + 0.3, y: 0)
                )
                .allowsHitTesting(false)
            )
            .onAppear {
                withAnimation(.linear(duration: 1.4).repeatForever(autoreverses: false)) {
                    phase = 1.3
                }
            }
    }
}

private extension View {
    func shimmer() -> some View { modifier(ShimmerModifier()) }
}
