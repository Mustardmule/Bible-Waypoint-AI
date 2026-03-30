//
//  MomentRecord.swift
//  Biblewaypoint
//

import Foundation
import SwiftData

@Model
final class MomentRecord {
    var id: UUID
    var title: String
    var previewText: String
    var userInputText: String
    var createdAt: Date

    init(id: UUID = UUID(), title: String, previewText: String, userInputText: String, createdAt: Date = .now) {
        self.id = id
        self.title = title
        self.previewText = previewText
        self.userInputText = userInputText
        self.createdAt = createdAt
    }
}
