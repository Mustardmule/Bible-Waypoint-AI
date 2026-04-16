//
//  ReadingTrackerView.swift
//  Biblewaypoint — Full-year reading streak tracker sheet
//

import SwiftUI

// MARK: - Main Sheet

struct ReadingTrackerView: View {
    @Bindable var tracker: ReadingTrackerViewModel
    let onClose: () -> Void

    private let dowLabels = ["S", "M", "T", "W", "T", "F", "S"]

    var body: some View {
        NavigationStack {
            ZStack {
                WaypointTheme.amberBackgroundGradient
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: WaypointTheme.Spacing.s6) {

                        // Streak header
                        streakHeader
                            .padding(.horizontal, WaypointTheme.Spacing.s6)
                            .padding(.top, WaypointTheme.Spacing.s4)

                        // Mark today button
                        markTodayButton
                            .padding(.horizontal, WaypointTheme.Spacing.s6)

                        // 12 month grids
                        ForEach(tracker.yearGrids) { month in
                            MonthGridView(
                                grid: month,
                                dowLabels: dowLabels,
                                isCompleted: { tracker.isCompleted($0) },
                                isToday: { tracker.isToday($0) },
                                isFuture: { tracker.isFuture($0) }
                            )
                            .padding(.horizontal, WaypointTheme.Spacing.s6)
                        }

                        // Year total
                        yearTotal
                            .padding(.horizontal, WaypointTheme.Spacing.s6)
                            .padding(.bottom, WaypointTheme.Spacing.s8)
                    }
                }
                .scrollIndicators(.hidden)
            }
            .navigationTitle("Reading Tracker")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done", action: onClose)
                        .fontWeight(.semibold)
                        .foregroundStyle(WaypointTheme.accent)
                }
            }
        }
    }

    // MARK: - Streak header

    private var streakHeader: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Your reading year")
                .font(.custom("Georgia", size: 26))
                .fontWeight(.bold)
                .foregroundStyle(WaypointTheme.textPrimary)

            if tracker.currentStreak > 0 {
                HStack(spacing: 6) {
                    Image(systemName: "flame.fill")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Color(red: 0.90, green: 0.40, blue: 0.10))
                    Text("\(tracker.currentStreak) day streak")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(WaypointTheme.textPrimary)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(Color(red: 1.0, green: 0.92, blue: 0.80).opacity(0.85))
                )
            } else {
                Text("Start a streak by reading today")
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(WaypointTheme.textSecondary)
            }
        }
    }

    // MARK: - Mark today

    private var markTodayButton: some View {
        Button(action: {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.65)) {
                tracker.markToday()
            }
        }) {
            HStack(spacing: 8) {
                Image(systemName: tracker.isTodayMarked ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(tracker.isTodayMarked ? WaypointTheme.accent : WaypointTheme.textSecondary)
                    .contentTransition(.symbolEffect(.replace))

                Text(tracker.isTodayMarked ? "Today marked as read" : "Mark today as read")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(tracker.isTodayMarked ? WaypointTheme.accent : WaypointTheme.textPrimary)
            }
            .padding(.horizontal, WaypointTheme.Spacing.s4)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: WaypointTheme.Radius.small, style: .continuous)
                    .fill(tracker.isTodayMarked
                          ? WaypointTheme.accent.opacity(0.08)
                          : Color.white.opacity(0.55))
                    .shadow(color: .black.opacity(0.04), radius: 4, y: 1)
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Year total

    private var yearTotal: some View {
        HStack {
            Spacer()
            Text("\(tracker.totalDaysReadThisYear) day\(tracker.totalDaysReadThisYear == 1 ? "" : "s") read this year")
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(WaypointTheme.textSecondary)
            Spacer()
        }
        .padding(.top, WaypointTheme.Spacing.s2)
    }
}

// MARK: - Month Grid

private struct MonthGridView: View {
    let grid: ReadingTrackerViewModel.MonthGrid
    let dowLabels: [String]
    let isCompleted: (String) -> Bool
    let isToday: (String) -> Bool
    let isFuture: (String) -> Bool

    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: 4),
        count: 7
    )

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            // Month label
            Text(grid.shortName.uppercased())
                .font(.system(size: 11, weight: .semibold))
                .tracking(1.0)
                .foregroundStyle(WaypointTheme.textSecondary)

            // Day-of-week header
            LazyVGrid(columns: columns, spacing: 4) {
                ForEach(dowLabels, id: \.self) { label in
                    Text(label)
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(WaypointTheme.textTertiary)
                        .frame(maxWidth: .infinity)
                }
            }

            // Day dots
            LazyVGrid(columns: columns, spacing: 6) {
                ForEach(grid.cells) { cell in
                    DotView(
                        cell: cell,
                        isCompleted: cell.dateString.map { isCompleted($0) } ?? false,
                        isToday: cell.dateString.map { isToday($0) } ?? false,
                        isFuture: cell.dateString.map { isFuture($0) } ?? false
                    )
                }
            }
        }
        .padding(WaypointTheme.Spacing.s4)
        .background(
            RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                .fill(Color.white.opacity(0.48))
                .shadow(color: .black.opacity(0.04), radius: 6, y: 2)
        )
        .overlay(
            RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                .strokeBorder(Color.white.opacity(0.6), lineWidth: 0.5)
        )
    }
}

// MARK: - Individual Dot

private struct DotView: View {
    let cell: ReadingTrackerViewModel.DayCell
    let isCompleted: Bool
    let isToday: Bool
    let isFuture: Bool

    var body: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height)
            ZStack {
                if cell.dateString != nil {
                    dotShape(size: size)
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .aspectRatio(1, contentMode: .fit)
    }

    @ViewBuilder
    private func dotShape(size: CGFloat) -> some View {
        let dotSize = size * 0.72

        if isCompleted {
            Circle()
                .fill(WaypointTheme.accent)
                .frame(width: dotSize, height: dotSize)
                .scaleEffect(isCompleted ? 1.0 : 0.6)
                .overlay(
                    Circle()
                        .strokeBorder(WaypointTheme.accent.opacity(0.18), lineWidth: 1.5)
                        .frame(width: dotSize + 3, height: dotSize + 3)
                )
        } else if isToday {
            Circle()
                .strokeBorder(WaypointTheme.accent, lineWidth: 2)
                .frame(width: dotSize, height: dotSize)
                .overlay(
                    Circle()
                        .fill(WaypointTheme.accent.opacity(0.12))
                        .frame(width: dotSize - 3, height: dotSize - 3)
                )
        } else if isFuture {
            Circle()
                .strokeBorder(WaypointTheme.textTertiary.opacity(0.25), lineWidth: 1)
                .frame(width: dotSize, height: dotSize)
        } else {
            // Past, unread
            Circle()
                .strokeBorder(WaypointTheme.textSecondary.opacity(0.30), lineWidth: 1)
                .frame(width: dotSize, height: dotSize)
        }
    }
}
