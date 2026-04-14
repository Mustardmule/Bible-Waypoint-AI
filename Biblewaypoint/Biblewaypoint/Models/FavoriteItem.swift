//
//  FavoriteItem.swift
//  Biblewaypoint — unified saved items (deck cards, experiences, scripture chapters)
//

import Foundation
import SwiftData

@Model
final class FavoriteItem {
    var id: UUID
    /// Stable key for upsert/toggle (e.g. deck card id, content hash, read:Book:3:WEB).
    var dedupeKey: String
    /// `FavoriteKind` raw value.
    var kind: String
    var title: String
    var subtitle: String
    var payloadJSON: String
    var createdAt: Date

    init(
        id: UUID = UUID(),
        dedupeKey: String,
        kind: String,
        title: String,
        subtitle: String,
        payloadJSON: String,
        createdAt: Date = .now
    ) {
        self.id = id
        self.dedupeKey = dedupeKey
        self.kind = kind
        self.title = title
        self.subtitle = subtitle
        self.payloadJSON = payloadJSON
        self.createdAt = createdAt
    }
}
