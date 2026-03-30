//
//  HistorySheetView.swift
//  Biblewaypoint
//

import SwiftUI
import SwiftData

struct HistorySheetView: View {
    @Query(sort: \MomentRecord.createdAt, order: .reverse) private var moments: [MomentRecord]
    let onSelect: (MomentRecord) -> Void
    let onNewMoment: () -> Void
    let onClose: () -> Void

    private let sectionOrder = ["TODAY", "YESTERDAY", "EARLIER"]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button(action: onNewMoment) {
                        Text("+ New Moment")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(Color.brown.opacity(0.75), in: RoundedRectangle(cornerRadius: 14))
                            .foregroundStyle(.white)
                    }
                    .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                    .listRowBackground(Color.clear)
                }
                ForEach(sectionOrder, id: \.self) { key in
                    if let items = grouped[key], !items.isEmpty {
                        Section(header: Text(key).font(.caption).foregroundStyle(.secondary)) {
                            ForEach(items, id: \.id) { m in
                                Button {
                                    onSelect(m)
                                } label: {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(m.title)
                                            .font(.headline)
                                            .foregroundStyle(WaypointTheme.textPrimary)
                                        Text(m.previewText)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                            .lineLimit(2)
                                        Text(m.createdAt, style: .time)
                                            .font(.caption2)
                                            .foregroundStyle(.tertiary)
                                    }
                                    .padding(.vertical, 4)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Your Waypoints")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done", action: onClose)
                }
            }
        }
    }

    private var grouped: [String: [MomentRecord]] {
        let cal = Calendar.current
        var result: [String: [MomentRecord]] = [:]
        for m in moments {
            let key: String
            if cal.isDateInToday(m.createdAt) { key = "TODAY" }
            else if cal.isDateInYesterday(m.createdAt) { key = "YESTERDAY" }
            else { key = "EARLIER" }
            result[key, default: []].append(m)
        }
        return result
    }
}
