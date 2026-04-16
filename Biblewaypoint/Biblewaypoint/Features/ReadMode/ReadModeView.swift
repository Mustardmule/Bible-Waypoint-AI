//
//  ReadModeView.swift
//  Biblewaypoint
//

import SwiftData
import SwiftUI

// MARK: - Root

struct ReadModeView: View {
    @Binding var isPresented: Bool
    @Bindable var preferences: UserPreferences
    /// When set, opens directly to this book+chapter (optionally scrolling to a verse).
    var openAt: (bookName: String, chapter: Int, verse: Int?)? = nil

    @State private var step: Step = .books
    @State private var openAtVerse: Int? = nil
    @State private var catalog: [BibleCatalogEntry] = []
    @State private var catalogLoadError: String?

    private enum Step: Hashable {
        case books
        case chapters(BibleCatalogEntry)
        case reader(book: BibleCatalogEntry, chapter: Int)
    }

    var body: some View {
        contentView
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                BackgroundLayer()
            }
            .task {
                await loadCatalog()
            }
    }

    @ViewBuilder
    private var contentView: some View {
        switch step {
        case .books:
            BookListView(
                catalog: catalog,
                loadError: catalogLoadError,
                onBack: { isPresented = false }
            ) { book in
                withAnimation(.easeInOut(duration: 0.25)) { step = .chapters(book) }
            }
        case .chapters(let book):
            ChapterGridView(book: book, onBack: { withAnimation(.easeInOut(duration: 0.25)) { goBack() } }) { chapter in
                withAnimation(.easeInOut(duration: 0.25)) { step = .reader(book: book, chapter: chapter) }
            }
        case .reader(let book, let chapter):
            ChapterReaderView(
                book: book,
                chapter: chapter,
                translation: preferences.translation,
                scrollToVerse: openAtVerse,
                hasPreviousChapter: previousReadableChapter(from: book, chapter: chapter) != nil,
                hasNextChapter: nextReadableChapter(from: book, chapter: chapter) != nil,
                onPreviousChapter: {
                    openAtVerse = nil
                    guard let dest = previousReadableChapter(from: book, chapter: chapter) else { return }
                    withAnimation(.easeInOut(duration: 0.25)) {
                        step = .reader(book: dest.book, chapter: dest.chapter)
                    }
                },
                onNextChapter: {
                    openAtVerse = nil
                    guard let dest = nextReadableChapter(from: book, chapter: chapter) else { return }
                    withAnimation(.easeInOut(duration: 0.25)) {
                        step = .reader(book: dest.book, chapter: dest.chapter)
                    }
                },
                onBack: { withAnimation(.easeInOut(duration: 0.25)) { goBack() } }
            )
        }
    }

    /// Next chapter in the same book, or chapter 1 of the following book in canonical order.
    private func nextReadableChapter(from book: BibleCatalogEntry, chapter: Int) -> (book: BibleCatalogEntry, chapter: Int)? {
        if chapter < book.chapterCount {
            return (book, chapter + 1)
        }
        guard let idx = catalog.firstIndex(where: { $0.id == book.id }),
              idx + 1 < catalog.count else { return nil }
        let nextBook = catalog[idx + 1]
        return (nextBook, 1)
    }

    /// Previous chapter in the same book, or last chapter of the preceding book.
    private func previousReadableChapter(from book: BibleCatalogEntry, chapter: Int) -> (book: BibleCatalogEntry, chapter: Int)? {
        if chapter > 1 {
            return (book, chapter - 1)
        }
        guard let idx = catalog.firstIndex(where: { $0.id == book.id }),
              idx > 0 else { return nil }
        let prevBook = catalog[idx - 1]
        return (prevBook, prevBook.chapterCount)
    }

    private func goBack() {
        switch step {
        case .reader(let book, _):
            step = .chapters(book)
        case .chapters:
            step = .books
        case .books:
            break
        }
    }

    private func loadCatalog() async {
        do {
            let entries = try BibleScriptureReader.catalogEntries()
            await MainActor.run {
                catalog = entries
                catalogLoadError = nil
                // If a deep-link target was provided, jump straight to the reader
                if let target = openAt,
                   let book = entries.first(where: { $0.name.caseInsensitiveCompare(target.bookName) == .orderedSame }) {
                    openAtVerse = target.verse
                    step = .reader(book: book, chapter: target.chapter)
                }
            }
        } catch {
            await MainActor.run {
                catalog = []
                catalogLoadError = error.localizedDescription
            }
        }
    }
}

// MARK: - Shared Header

private struct ReadModeHeader: View {
    let title: String
    let onBack: () -> Void

    var body: some View {
        HStack(spacing: WaypointTheme.Spacing.s3) {
            Button(action: onBack) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(WaypointTheme.textPrimary)
                    .frame(minWidth: 44, minHeight: 44)
                    .contentShape(Rectangle())
            }

            Text(title)
                .font(.system(size: WaypointTheme.FontSize.headline, weight: .medium))
                .foregroundStyle(WaypointTheme.textPrimary)

            Spacer()
        }
        .padding(.horizontal, WaypointTheme.Spacing.s6)
        .padding(.top, WaypointTheme.Spacing.s3)
        .padding(.bottom, WaypointTheme.Spacing.s3)
    }
}

// MARK: - Section Label

private struct SectionLabel: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: WaypointTheme.FontSize.caption, weight: .medium))
            .tracking(0.6)
            .textCase(.uppercase)
            .foregroundStyle(Color(red: 0.482, green: 0.200, blue: 0.024).opacity(0.5))
    }
}

// MARK: - Books List

private struct BookListView: View {
    let catalog: [BibleCatalogEntry]
    let loadError: String?
    let onBack: () -> Void
    let onBook: (BibleCatalogEntry) -> Void
    @State private var query = ""

    var body: some View {
        VStack(spacing: 0) {
            ReadModeHeader(title: "Books of the Bible", onBack: onBack)

            if let loadError {
                Text("Could not load Bible catalog: \(loadError)")
                    .font(.caption)
                    .foregroundStyle(.red)
                    .padding(.horizontal, WaypointTheme.Spacing.s6)
            }

            HStack(spacing: WaypointTheme.Spacing.s3) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 15))
                    .foregroundStyle(Color(red: 0.482, green: 0.200, blue: 0.024).opacity(0.3))

                TextField("", text: $query, prompt: Text("Search book")
                    .font(.system(size: WaypointTheme.FontSize.bodySmall))
                    .foregroundStyle(Color(red: 0.482, green: 0.200, blue: 0.024).opacity(0.3))
                )
                .font(.system(size: WaypointTheme.FontSize.bodySmall))
                .foregroundStyle(WaypointTheme.textPrimary)

                if !query.isEmpty {
                    Button { query = "" } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 14))
                            .foregroundStyle(Color(red: 0.482, green: 0.200, blue: 0.024).opacity(0.3))
                    }
                }
            }
            .padding(.horizontal, WaypointTheme.Spacing.s4)
            .padding(.vertical, WaypointTheme.Spacing.s3)
            .background(Color.white.opacity(0.6), in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium))
            .padding(.horizontal, WaypointTheme.Spacing.s6)
            .padding(.bottom, WaypointTheme.Spacing.s4)

            ScrollView {
                LazyVStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
                    section("Old Testament", books: filtered.filter { $0.testament == .old })
                    section("New Testament", books: filtered.filter { $0.testament == .new })
                }
                .padding(.top, WaypointTheme.Spacing.s4)
                .padding(.bottom, WaypointTheme.Spacing.s8)
            }
        }
    }

    private func section(_ title: String, books: [BibleCatalogEntry]) -> some View {
        Group {
            if !books.isEmpty {
                SectionLabel(text: title)
                    .padding(.horizontal, WaypointTheme.Spacing.s6)
                    .padding(.bottom, 4)

                ForEach(books) { book in
                    Button { onBook(book) } label: {
                        HStack(spacing: 0) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(book.name)
                                    .font(.system(size: WaypointTheme.FontSize.body, weight: .medium))
                                    .foregroundStyle(WaypointTheme.textPrimary)
                                Text(book.category)
                                    .font(.system(size: WaypointTheme.FontSize.caption, weight: .medium))
                                    .foregroundStyle(Color(red: 0.482, green: 0.200, blue: 0.024).opacity(0.5))
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(Color(red: 0.482, green: 0.200, blue: 0.024).opacity(0.3))
                        }
                        .padding(.horizontal, WaypointTheme.Spacing.s4)
                        .frame(minHeight: 72)
                        .background(Color.white.opacity(0.6), in: RoundedRectangle(cornerRadius: 14))
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, WaypointTheme.Spacing.s6)
                }
            }
        }
    }

    private var filtered: [BibleCatalogEntry] {
        if query.isEmpty { return catalog }
        return catalog.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }
}

// MARK: - Chapters Grid

private struct ChapterGridView: View {
    let book: BibleCatalogEntry
    let onBack: () -> Void
    let onChapter: (Int) -> Void

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 5)

    var body: some View {
        VStack(spacing: 0) {
            ReadModeHeader(title: book.name, onBack: onBack)

            ScrollView {
                VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
                    VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s2) {
                        Text("\(book.chapterCount) Chapters • \(book.category)")
                            .font(.system(size: WaypointTheme.FontSize.caption))
                            .foregroundStyle(Color(red: 0.482, green: 0.200, blue: 0.024).opacity(0.5))

                        Text(blurb(for: book.name))
                            .font(.system(size: WaypointTheme.FontSize.bodySmall))
                            .foregroundStyle(Color(red: 0.275, green: 0.098, blue: 0.004).opacity(0.7))
                            .lineSpacing(22.75 - WaypointTheme.FontSize.bodySmall)
                    }
                    .padding(WaypointTheme.Spacing.s4)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white.opacity(0.5), in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium))

                    SectionLabel(text: "SELECT A CHAPTER TO BEGIN READING")
                        .padding(.top, WaypointTheme.Spacing.s2)

                    LazyVGrid(columns: columns, spacing: 12) {
                        ForEach(1...book.chapterCount, id: \.self) { n in
                            Button { onChapter(n) } label: {
                                Text("\(n)")
                                    .font(.system(size: WaypointTheme.FontSize.body, weight: .medium))
                                    .foregroundStyle(Color(red: 0.275, green: 0.098, blue: 0.004).opacity(0.8))
                                    .frame(width: 59, height: 59)
                                    .background(
                                        RoundedRectangle(cornerRadius: 14)
                                            .fill(Color.white.opacity(0.6))
                                            .shadow(color: Color.black.opacity(0.06), radius: 4, x: 0, y: 2)
                                    )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal, WaypointTheme.Spacing.s6)
                .padding(.top, WaypointTheme.Spacing.s2)
                .padding(.bottom, WaypointTheme.Spacing.s8)
            }
        }
    }

    private func blurb(for name: String) -> String {
        if name == "Genesis" {
            return "Genesis records the creation of the world, the beginnings of humanity, and the covenant with Abraham's descendants."
        }
        return "Scripture reading for \(name)."
    }
}

// MARK: - Chapter Reader

private struct ChapterReaderView: View {
    let book: BibleCatalogEntry
    let chapter: Int
    let translation: String
    /// When non-nil, the view scrolls to this verse and applies a temporary focus highlight after loading.
    var scrollToVerse: Int? = nil
    let hasPreviousChapter: Bool
    let hasNextChapter: Bool
    let onPreviousChapter: () -> Void
    let onNextChapter: () -> Void
    let onBack: () -> Void

    @Environment(\.modelContext) private var modelContext
    @State private var verses: [(verse: Int, text: String)] = []
    @State private var loadError: String?
    @State private var isChapterSaved: Bool = false
    @State private var isHighlighting: Bool = false
    @State private var highlightedVerseNumbers: Set<Int> = []
    @State private var focusedVerse: Int? = nil

    private var translationLabel: String {
        let t = translation.uppercased()
        if t == "WEB" { return "WEB" }
        return "KJV"
    }

    var body: some View {
        VStack(spacing: 0) {
            ReadModeHeader(title: "\(book.name) \(chapter) · \(translationLabel)", onBack: onBack)

            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s4) {
                        if let loadError {
                            Text(loadError)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        } else if verses.isEmpty {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            ForEach(verses, id: \.verse) { row in
                                verseRow(verse: row.verse, text: row.text, isFocused: focusedVerse == row.verse)
                                    .id(row.verse)
                            }
                        }
                    }
                    .padding(.horizontal, WaypointTheme.Spacing.s6)
                    .padding(.top, WaypointTheme.Spacing.s4)
                    .padding(.bottom, WaypointTheme.Spacing.s8)
                }
                .id("\(book.name)-\(chapter)-\(translation)")
                .onChange(of: verses.count) { _, count in
                    guard let target = scrollToVerse, count > 0 else { return }
                    Task { @MainActor in
                        try? await Task.sleep(for: .milliseconds(120))
                        withAnimation(.easeOut(duration: 0.4)) {
                            proxy.scrollTo(target, anchor: .top)
                        }
                        focusedVerse = target
                        try? await Task.sleep(for: .seconds(2.5))
                        withAnimation(.easeOut(duration: 0.6)) { focusedVerse = nil }
                    }
                }
            }

            chapterNavigationBar

            if isHighlighting {
                Text("Tap a verse to highlight · tap again to remove")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(WaypointTheme.accent)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background(Color.yellow.opacity(0.14))
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
            }

            HStack {
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) { isHighlighting.toggle() }
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "highlighter")
                            .font(.system(size: 16))
                            .foregroundStyle(isHighlighting ? WaypointTheme.accent : WaypointTheme.amberDeep)
                        Text("Highlight")
                            .font(.system(size: 10))
                            .foregroundStyle(isHighlighting ? WaypointTheme.accent : WaypointTheme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isHighlighting ? "Done highlighting" : "Highlight verses")

                Button(action: toggleChapterFavorite) {
                    VStack(spacing: 4) {
                        Image(systemName: isChapterSaved ? "heart.fill" : "heart")
                            .font(.system(size: 16))
                            .foregroundStyle(isChapterSaved ? WaypointTheme.accent : WaypointTheme.amberDeep)
                        Text("Save")
                            .font(.system(size: 10))
                            .foregroundStyle(WaypointTheme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isChapterSaved ? "Remove chapter from favorites" : "Save chapter to favorites")
            }
            .padding(.vertical, 10)
            .background(.ultraThinMaterial)
        }
        .task(id: "\(book.name)-\(chapter)-\(translation)") {
            isHighlighting = false
            await loadVerses()
            refreshChapterSavedState()
            loadHighlights()
        }
    }

    private var chapterNavigationBar: some View {
        HStack(spacing: WaypointTheme.Spacing.s4) {
            Button(action: onPreviousChapter) {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 14, weight: .semibold))
                    Text("Previous")
                        .font(.system(size: WaypointTheme.FontSize.bodySmall, weight: .medium))
                }
                .foregroundStyle(hasPreviousChapter ? WaypointTheme.accent : WaypointTheme.textTertiary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(Rectangle())
            }
            .disabled(!hasPreviousChapter)
            .buttonStyle(.plain)
            .accessibilityLabel("Previous chapter")

            Text("Chapter \(chapter) of \(book.chapterCount)")
                .font(.system(size: WaypointTheme.FontSize.caption, weight: .medium))
                .foregroundStyle(WaypointTheme.textSecondary)
                .lineLimit(1)
                .minimumScaleFactor(0.85)

            Button(action: onNextChapter) {
                HStack(spacing: 6) {
                    Text("Next")
                        .font(.system(size: WaypointTheme.FontSize.bodySmall, weight: .medium))
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                }
                .foregroundStyle(hasNextChapter ? WaypointTheme.accent : WaypointTheme.textTertiary)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .contentShape(Rectangle())
            }
            .disabled(!hasNextChapter)
            .buttonStyle(.plain)
            .accessibilityLabel("Next chapter")
        }
        .padding(.horizontal, WaypointTheme.Spacing.s6)
        .padding(.vertical, WaypointTheme.Spacing.s3)
        .background(.ultraThinMaterial)
    }

    private func loadVerses() async {
        verses = []
        loadError = nil
        let bookName = book.name
        let chap = chapter
        let trans = translation
        do {
            let rows = try await Task.detached(priority: .userInitiated) {
                try BibleScriptureReader.verses(translation: trans, bookName: bookName, chapter: chap)
            }.value
            verses = rows
        } catch {
            loadError = "Could not load this chapter: \(error.localizedDescription)"
        }
    }

    private func refreshChapterSavedState() {
        isChapterSaved = FavoriteActions.isScriptureChapterSaved(
            bookName: book.name,
            chapter: chapter,
            translation: translation,
            context: modelContext
        )
    }

    private func toggleChapterFavorite() {
        try? FavoriteActions.toggleScriptureChapter(
            bookName: book.name,
            chapter: chapter,
            translation: translation,
            context: modelContext
        )
        refreshChapterSavedState()
    }

    private func loadHighlights() {
        highlightedVerseNumbers = FavoriteActions.highlightedVerseNumbers(
            bookName: book.name,
            chapter: chapter,
            translation: translation,
            context: modelContext
        )
    }

    private func toggleVerseHighlight(_ verse: Int, text: String) {
        let wasHighlighted = highlightedVerseNumbers.contains(verse)
        try? FavoriteActions.toggleVerseHighlight(
            bookName: book.name,
            chapter: chapter,
            verse: verse,
            text: text,
            translation: translation,
            context: modelContext
        )
        withAnimation(.easeInOut(duration: 0.15)) {
            if wasHighlighted {
                highlightedVerseNumbers.remove(verse)
            } else {
                highlightedVerseNumbers.insert(verse)
            }
        }
    }

    private func verseRow(verse: Int, text: String, isFocused: Bool = false) -> some View {
        let isHighlighted = highlightedVerseNumbers.contains(verse)
        let bgColor: Color = {
            if isHighlighted { return Color.yellow.opacity(0.32) }
            if isFocused { return WaypointTheme.accent.opacity(0.13) }
            if isHighlighting { return Color.yellow.opacity(0.07) }
            return Color.clear
        }()
        return Text("\(verse)  \(text)")
            .font(.custom("Georgia", size: 17))
            .foregroundStyle(WaypointTheme.textPrimary)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.horizontal, 6)
            .padding(.vertical, isHighlighted || isHighlighting || isFocused ? 4 : 0)
            .background(bgColor, in: RoundedRectangle(cornerRadius: 5))
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .onTapGesture {
                guard isHighlighting else { return }
                toggleVerseHighlight(verse, text: text)
            }
            .animation(.easeInOut(duration: 0.15), value: isHighlighted)
            .animation(.easeInOut(duration: 0.4), value: isFocused)
    }
}
