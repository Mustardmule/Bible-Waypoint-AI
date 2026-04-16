//
//  ReadingTrackerViewModel.swift
//  Biblewaypoint — Tracks daily Bible reading dates locally.
//

import Foundation
import Observation

@Observable
@MainActor
final class ReadingTrackerViewModel {

    private static let userDefaultsKey = "waypoint.readingDates"

    // MARK: - State

    private(set) var completedDates: Set<String> = []

    // MARK: - Calendar data

    struct DayCell: Identifiable {
        let id: String
        let dateString: String?   // nil = leading empty spacer
        let dayNumber: Int?
    }

    struct MonthGrid: Identifiable {
        let id: Int               // 1-based month number
        let shortName: String
        let cells: [DayCell]
    }

    // MARK: - Init

    init() {
        load()
    }

    // MARK: - Today helpers

    private let calendar: Calendar = {
        var cal = Calendar.current
        cal.firstWeekday = 1  // Sunday first
        return cal
    }()

    private let isoFormatter: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "en_US_POSIX")
        f.dateFormat = "yyyy-MM-dd"
        return f
    }()

    var todayString: String {
        isoFormatter.string(from: Date())
    }

    var isTodayMarked: Bool {
        completedDates.contains(todayString)
    }

    // MARK: - Mark / unmark

    func markToday() {
        let key = todayString
        if completedDates.contains(key) {
            completedDates.remove(key)
        } else {
            completedDates.insert(key)
        }
        save()
    }

    /// Call from outside (e.g. ReadModeView dismiss) to silently log today.
    func logTodayIfNeeded() {
        guard !isTodayMarked else { return }
        completedDates.insert(todayString)
        save()
    }

    // MARK: - Day state queries

    func isCompleted(_ dateString: String) -> Bool {
        completedDates.contains(dateString)
    }

    func isToday(_ dateString: String) -> Bool {
        dateString == todayString
    }

    func isFuture(_ dateString: String) -> Bool {
        dateString > todayString
    }

    // MARK: - Stats

    var totalDaysReadThisYear: Int {
        let prefix = String(isoFormatter.string(from: Date()).prefix(4))
        return completedDates.filter { $0.hasPrefix(prefix) }.count
    }

    var currentStreak: Int {
        // Start counting from today (if marked) or yesterday (if today not yet marked).
        var checkDate: Date
        if isTodayMarked {
            checkDate = Date()
        } else {
            guard let yesterday = calendar.date(byAdding: .day, value: -1, to: Date()),
                  completedDates.contains(isoFormatter.string(from: yesterday)) else {
                return 0
            }
            checkDate = yesterday
        }

        var streak = 0
        while true {
            let ds = isoFormatter.string(from: checkDate)
            guard completedDates.contains(ds) else { break }
            streak += 1
            guard let prev = calendar.date(byAdding: .day, value: -1, to: checkDate) else { break }
            checkDate = prev
        }
        return streak
    }

    // MARK: - Year grid

    var yearGrids: [MonthGrid] {
        let year = calendar.component(.year, from: Date())
        return (1...12).map { buildMonthGrid(year: year, month: $0) }
    }

    private func buildMonthGrid(year: Int, month: Int) -> MonthGrid {
        let names = ["Jan","Feb","Mar","Apr","May","Jun",
                     "Jul","Aug","Sep","Oct","Nov","Dec"]

        var comps = DateComponents()
        comps.year  = year
        comps.month = month
        comps.day   = 1

        guard let firstDay = calendar.date(from: comps),
              let range = calendar.range(of: .day, in: .month, for: firstDay) else {
            return MonthGrid(id: month, shortName: names[month - 1], cells: [])
        }

        let daysInMonth = range.count
        // weekday is 1-indexed Sunday=1; convert to 0-indexed offset for the grid.
        let firstWeekday = calendar.component(.weekday, from: firstDay) - 1

        var cells: [DayCell] = []

        for i in 0..<firstWeekday {
            cells.append(DayCell(id: "pad_\(month)_\(i)", dateString: nil, dayNumber: nil))
        }

        for day in 1...daysInMonth {
            comps.day = day
            if let date = calendar.date(from: comps) {
                let ds = isoFormatter.string(from: date)
                cells.append(DayCell(id: ds, dateString: ds, dayNumber: day))
            }
        }

        return MonthGrid(id: month, shortName: names[month - 1], cells: cells)
    }

    func resetAllDates() {
        completedDates = []
        UserDefaults.standard.removeObject(forKey: Self.userDefaultsKey)
    }

    // MARK: - Persistence

    private func load() {
        if let saved = UserDefaults.standard.array(forKey: Self.userDefaultsKey) as? [String] {
            completedDates = Set(saved)
        }
    }

    private func save() {
        UserDefaults.standard.set(Array(completedDates), forKey: Self.userDefaultsKey)
    }
}
