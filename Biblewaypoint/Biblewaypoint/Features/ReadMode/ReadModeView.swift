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

    @State private var step: Step = .books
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
                translation: $preferences.translation,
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
                onBack: { withAnimation(.easeInOut(duration: 0.25)) { goBack() } }
            )
        }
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
    @Binding var translation: String
    let onBack: () -> Void
    let onBook: (BibleCatalogEntry) -> Void
    @State private var query = ""

    var body: some View {
        VStack(spacing: 0) {
            ReadModeHeader(title: "Books of the Bible", onBack: onBack)

            Picker("Translation", selection: $translation) {
                Text("KJV").tag("KJV")
                Text("WEB").tag("WEB")
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, WaypointTheme.Spacing.s6)
            .padding(.bottom, WaypointTheme.Spacing.s3)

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
    let onBack: () -> Void

    @State private var verses: [(verse: Int, text: String)] = []
    @State private var loadError: String?

    private var translationLabel: String {
        let t = translation.uppercased()
        if t == "WEB" { return "WEB" }
        return "KJV"
    }

    var body: some View {
        VStack(spacing: 0) {
            ReadModeHeader(title: "\(book.name) \(chapter) · \(translationLabel)", onBack: onBack)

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
                            Text("\(row.verse)  \(row.text)")
                                .font(.custom("Georgia", size: 17))
                                .foregroundStyle(WaypointTheme.textPrimary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .padding(.horizontal, WaypointTheme.Spacing.s6)
                .padding(.top, WaypointTheme.Spacing.s4)
                .padding(.bottom, WaypointTheme.Spacing.s8)
            }

            HStack {
                readerTool("book", "Font")
                readerTool("tag", "Highlight")
                readerTool("square.and.pencil", "Notes")
                readerTool("bookmark", "Save")
            }
            .padding(.vertical, 10)
            .background(.ultraThinMaterial)
        }
        .task(id: "\(book.name)-\(chapter)-\(translation)") {
            await loadVerses()
        }
    }

    private func loadVerses() async {
        await MainActor.run {
            verses = []
            loadError = nil
        }
        do {
            let rows = try BibleScriptureReader.verses(
                translation: translation,
                bookName: book.name,
                chapter: chapter
            )
            await MainActor.run {
                verses = rows
            }
        } catch {
            await MainActor.run {
                loadError = "Could not load this chapter: \(error.localizedDescription)"
            }
        }
    }

    private func readerTool(_ icon: String, _ label: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundStyle(WaypointTheme.amberDeep)
            Text(label)
                .font(.system(size: 10))
                .foregroundStyle(WaypointTheme.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}
