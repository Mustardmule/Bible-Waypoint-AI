//
//  ExperienceModels.swift
//  Biblewaypoint
//

import Foundation

struct ExperienceModel: Equatable {
    var reflection: String
    var scriptureText: String
    var scriptureReference: String
    var prayer: String
    var actionStep: String
}

enum LiquidAppState: Equatable {
    case onboarding(step: Int)
    case idle
    case listening
    case generating
    case experience(ExperienceModel)
}
