//
//  TraditionalPrayerCatalog.swift
//  Biblewaypoint — Compatibility shim; all content now lives in PrayerCatalog.swift.
//
//  AmbientCard and SessionCurator reference TraditionalPrayerCard and
//  TraditionalPrayerCatalog.ambientTraditionalPrayers. This file keeps
//  those callers working without changes while PrayerCatalog is the
//  single source of truth.
//

import Foundation

enum TraditionalPrayerCatalog {
    /// Traditional prayers forwarded to AmbientContent / SessionCurator.
    static var ambientTraditionalPrayers: [TraditionalPrayerCard] {
        PrayerCatalog.traditional.map { entry in
            TraditionalPrayerCard(title: entry.title, summary: "", body: entry.body)
        }
    }
}
