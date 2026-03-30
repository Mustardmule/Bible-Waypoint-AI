//
//  PrayerType.swift
//  BibleWaypoint — category string constants for PrayerTypeToScripture
//

import Foundation

/// String identifiers used by `PrayerTypeToScripture.getReferences(for:)` switch cases.
enum PrayerType {
    enum Emotional {
        static let anxietyAndFear = "Emotional.anxietyAndFear"
        static let gratitudeAndJoy = "Emotional.gratitudeAndJoy"
        static let griefAndLoss = "Emotional.griefAndLoss"
        static let stressAndOverwhelm = "Emotional.stressAndOverwhelm"
        static let depressionAndDiscouragement = "Emotional.depressionAndDiscouragement"
        static let loneliness = "Emotional.loneliness"
        static let angerAndResentment = "Emotional.angerAndResentment"
        static let guiltAndShame = "Emotional.guiltAndShame"
    }

    enum LifeStage {
        static let illnessAndHealthStruggles = "LifeStage.illnessAndHealthStruggles"
        static let marriageAndRelationships = "LifeStage.marriageAndRelationships"
        static let careerAndWork = "LifeStage.careerAndWork"
        static let studentLife = "LifeStage.studentLife"
        static let parenting = "LifeStage.parenting"
        static let pregnancyAndNewBaby = "LifeStage.pregnancyAndNewBaby"
        static let retirementAndAging = "LifeStage.retirementAndAging"
        static let financialStruggle = "LifeStage.financialStruggle"
    }

    enum LifeTransitions {
        static let newBeginnings = "LifeTransitions.newBeginnings"
        static let movingRelocation = "LifeTransitions.movingRelocation"
        static let forgivenessSeekingOrGiving = "LifeTransitions.forgivenessSeekingOrGiving"
        static let facingDifficultDecisions = "LifeTransitions.facingDifficultDecisions"
        static let addictionAndRecovery = "LifeTransitions.addictionAndRecovery"
        static let purposeAndCalling = "LifeTransitions.purposeAndCalling"
    }

    enum SpecialCircumstances {
        static let traumaAndPTSD = "SpecialCircumstances.traumaAndPTSD"
        static let divorceAndSeparation = "SpecialCircumstances.divorceAndSeparation"
        static let caregiving = "SpecialCircumstances.caregiving"
        static let celebratingSuccess = "SpecialCircumstances.celebratingSuccess"
    }
}
