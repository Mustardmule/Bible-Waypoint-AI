//
//  VerseSnippets.swift
//  Biblewaypoint — local verse text for references returned by PrayerTypeToScripture
//

import Foundation

enum VerseSnippets {
    static func text(for reference: String) -> String {
        known[reference] ?? "Open your Bible to read \(reference)."
    }

    private static let known: [String: String] = [
        "Philippians 4:6-7": "Do not be anxious about anything, but in every situation, by prayer and petition, with thanksgiving, present your requests to God. And the peace of God, which transcends all understanding, will guard your hearts and your minds in Christ Jesus.",
        "John 14:27": "Peace I leave with you; my peace I give you. I do not give to you as the world gives. Do not let your hearts be troubled and do not be afraid.",
        "Isaiah 26:3": "You will keep in perfect peace those whose minds are steadfast, because they trust in you.",
        "Matthew 11:28": "Come to me, all you who are weary and burdened, and I will give you rest.",
        "Psalms 23:4": "Even though I walk through the darkest valley, I will fear no evil, for you are with me; your rod and your staff, they comfort me.",
        "Isaiah 41:10": "So do not fear, for I am with you; do not be dismayed, for I am your God. I will strengthen you and help you; I will uphold you with my righteous right hand.",
        "Proverbs 3:5-6": "Trust in the Lord with all your heart and lean not on your own understanding; in all your ways submit to him, and he will make your paths straight.",
        "Jeremiah 29:11": "For I know the plans I have for you, declares the Lord, plans to prosper you and not to harm you, plans to give you hope and a future.",
    ]
}
