//
//  ProfileJSONCoding.swift
//  Biblewaypoint
//

import Foundation

enum ProfileJSONCoding {
    static func encodeStrings(_ strings: [String]) -> String {
        guard let data = try? JSONEncoder().encode(strings) else { return "[]" }
        return String(data: data, encoding: .utf8) ?? "[]"
    }

    static func decodeStrings(_ json: String) -> [String] {
        guard let data = json.data(using: .utf8),
              let arr = try? JSONDecoder().decode([String].self, from: data) else { return [] }
        return arr
    }
}
