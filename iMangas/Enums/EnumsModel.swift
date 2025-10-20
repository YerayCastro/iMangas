//
//  EnumsModel.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import Foundation
import SwiftUI

enum Demographics: String, Codable, CaseIterable, Identifiable {
    case seinen = "Seinen"
    case shounen = "Shounen"
    case shoujo = "Shoujo"
    case josei = "Josei"
    case kids = "Kids"
    
    var id: Self { self }
    
    var color: Color {
        switch self {
        case .seinen:
                .blue
        case .shounen:
                .red
        case .shoujo:
                .green
        case .josei:
                .yellow
        case .kids:
                .cyan
        }
    }
    var emoji: String {
        switch self {
        case .seinen:
            "👨‍🎓"
        case .shounen:
            "👦"
        case .shoujo:
            "👩"
        case .josei:
            "👱‍♀️"
        case .kids:
            "🧒"
        }
    }
}

enum Genres: String, Codable, CaseIterable, Identifiable {
    case action = "Action"
    case adventure = "Adventure"
    case awardWinning = "Award Winning"
    case drama = "Drama"
    case fantasy = "Fantasy"
    case horror = "Horror"
    case supernatural = "Supernatural"
    case mystery = "Mystery"
    case sliceOfLive = "Slice of Life"
    case comedy = "Comedy"
    case sciFi = "Sci-Fi"
    case suspense = "Suspense"
    case sports = "Sports"
    case ecchi = "Ecchi"
    case romance = "Romance"
    case girlsLove = "Girls Love"
    case boysLove = "Boys Love"
    case gourmet = "Gourmet"
    case erotica = "Erotica"
    case hentai = "Hentai"
    case avantGarde = "Avant Garde"
    
    var id: Self { self }
    
    var color: Color {
        switch self {
        case .action:
                .blue
        case .adventure:
                .orange
        case .awardWinning:
                .mint
        case .drama:
                .cyan
        case .fantasy:
                .brown
        case .horror:
                .green
        case .supernatural:
                .indigo
        case .mystery:
                .pink
        case .sliceOfLive:
                .purple
        case .comedy:
                .red
        case .sciFi:
                .teal
        case .suspense:
                .yellow
        case .sports:
                .gray
        case .ecchi:
                .black
        case .romance:
                .cyan
        case .girlsLove:
                .orange
        case .boysLove:
                .blue
        case .gourmet:
                .indigo
        case .erotica:
                .red
        case .hentai:
                .brown
        case .avantGarde:
                .yellow
        }
    }
    var emoji: String {
        switch self {
        case .action:
            "🦹‍♂️"
        case .adventure:
            "🦸‍♂️"
        case .awardWinning:
            "🏆"
        case .drama:
            "😨"
        case .fantasy:
            "🧙‍♂️"
        case .horror:
            "🧟‍♂️"
        case .supernatural:
            "🥷"
        case .mystery:
            "🕵️‍♂️"
        case .sliceOfLive:
            "👨‍🎨"
        case .comedy:
            "🤣"
        case .sciFi:
            "🧌"
        case .suspense:
            "🕵️‍♀️"
        case .sports:
            "⚽️"
        case .ecchi:
            "🤬"
        case .romance:
            "😍"
        case .girlsLove:
            "👩‍❤️‍👩"
        case .boysLove:
            "👨‍❤️‍👨"
        case .gourmet:
            "👨‍🍳"
        case .erotica:
            "🔷🔷"
        case .hentai:
            "🔞"
        case .avantGarde:
            "😎"
        }
    }
}

enum Themes: String, Codable, CaseIterable, Identifiable {
        case gore = "Gore"
        case military = "Military"
        case mythology = "Mythology"
        case psychological = "Psychological"
        case historical = "Historical"
        case samurai = "Samurai"
        case romanticSubtext = "Romantic Subtext"
        case school = "School"
        case adultCast = "Adult Cast"
        case parody = "Parody"
        case superPower = "Super Power"
        case teamSports = "Team Sports"
        case delinquents = "Delinquents"
        case workplace = "Workplace"
        case survival = "Survival"
        case childcare = "Childcare"
        case iyashikei = "Iyashikei"
        case reincarnation = "Reincarnation"
        case showbiz = "Showbiz"
        case anthropomorphic = "Anthropomorphic"
        case lovePolygon = "Love Polygon"
        case music = "Music"
        case mecha = "Mecha"
        case combatSports = "Combat Sports"
        case isekai = "Isekai"
        case gagHumor = "Gag Humor"
        case crossdressing = "Crossdressing"
        case reverseHarem = "Reverse Harem"
        case martialArts = "Martial Arts"
        case visualArts = "Visual Arts"
        case harem = "Harem"
        case otakuCulture = "Otaku Culture"
        case timeTravel = "Time Travel"
        case videGame = "Video Game"
        case strategyGame = "Strategy Game"
        case vampire = "Vampire"
        case mahouShoujo = "Mahou Shoujo"
        case highStakesGame = "High Stakes Game"
        case cgdct = "CGDCT"
        case organizedCrime = "Organized Crime"
        case detective = "Detective"
        case performingArts = "Performing Arts"
        case medical = "Medical"
        case space = "Space"
        case memoir = "Memoir"
        case villainess = "Villainess"
        case racing = "Racing"
        case pets = "Pets"
        case magicalSexShift = "Magical Sex Shift"
        case educational = "Educational"
        case idolsFemale = "Idols (Female)"
        case idolsMale = "Idols (Male)"
    
    var id: Self { self }
    
    var color: Color {
        switch self {
        case .gore:
                .blue
        case .military:
                .black
        case .mythology:
                .brown
        case .psychological:
                .cyan
        case .historical:
                .gray
        case .samurai:
                .green
        case .romanticSubtext:
                .indigo
        case .school:
                .mint
        case .adultCast:
                .orange
        case .parody:
                .pink
        case .superPower:
                .purple
        case .teamSports:
                .red
        case .delinquents:
                .teal
        case .workplace:
                .yellow
        case .survival:
                .blue
        case .childcare:
                .cyan
        case .iyashikei:
                .green
        case .reincarnation:
                .indigo
        case .showbiz:
                .mint
        case .anthropomorphic:
                .red
        case .lovePolygon:
                .orange
        case .music:
                .orange
        case .mecha:
                .gray
        case .combatSports:
                .blue
        case .isekai:
                .cyan
        case .gagHumor:
                .red
        case .crossdressing:
                .black
        case .reverseHarem:
                .brown
        case .martialArts:
                .green
        case .visualArts:
                .indigo
        case .harem:
                .cyan
        case .otakuCulture:
                .teal
        case .timeTravel:
                .yellow
        case .videGame:
                .blue
        case .strategyGame:
                .gray
        case .vampire:
                .brown
        case .mahouShoujo:
                .orange
        case .highStakesGame:
                .mint
        case .cgdct:
                .teal
        case .organizedCrime:
                .gray
        case .detective:
                .blue
        case .performingArts:
                .mint
        case .medical:
                .pink
        case .space:
                .blue
        case .memoir:
                .orange
        case .villainess:
                .red
        case .racing:
                .cyan
        case .pets:
                .brown
        case .magicalSexShift:
                .black
        case .educational:
                .orange
        case .idolsFemale:
                .green
        case .idolsMale:
                .mint
        }
    }
    var emoji: String {
        switch self {
        case .gore:
            "🧟‍♂️"
        case .military:
            "👮‍♀️"
        case .mythology:
            "🧙‍♂️"
        case .psychological:
            "👨‍⚖️"
        case .historical:
            "🏰"
        case .samurai:
            "🥷"
        case .romanticSubtext:
            "👩‍❤️‍💋‍👨"
        case .school:
            "👨‍🏫"
        case .adultCast:
            "🔞"
        case .parody:
            "🤣"
        case .superPower:
            "🦸‍♂️"
        case .teamSports:
            "🤼"
        case .delinquents:
            "👮‍♂️"
        case .workplace:
            "👨‍💻"
        case .survival:
            "🧛‍♂️"
        case .childcare:
            "👶"
        case .iyashikei:
            "😕"
        case .reincarnation:
            "😵"
        case .showbiz:
            "🤡"
        case .anthropomorphic:
            "😵‍💫"
        case .lovePolygon:
            "👨‍❤️‍👨"
        case .music:
            "🎵"
        case .mecha:
            "🧨"
        case .combatSports:
            "🤼"
        case .isekai:
            "🌏"
        case .gagHumor:
            "😀"
        case .crossdressing:
            "🧕"
        case .reverseHarem:
            "😵‍💫"
        case .martialArts:
            "🥋"
        case .visualArts:
            "🖼️"
        case .harem:
            "😵‍💫"
        case .otakuCulture:
            "🦹‍♂️"
        case .timeTravel:
            "🚀"
        case .videGame:
            "🎮"
        case .strategyGame:
            "♟️"
        case .vampire:
            "🧛‍♂️"
        case .mahouShoujo:
            "😵"
        case .highStakesGame:
            "🤼"
        case .cgdct:
            "😵"
        case .organizedCrime:
            "😈"
        case .detective:
            "🕵️‍♀️"
        case .performingArts:
            "🖼️"
        case .medical:
            "👨‍⚕️"
        case .space:
            "👨‍🚀"
        case .memoir:
            "🤯"
        case .villainess:
            "😈"
        case .racing:
            "🏁"
        case .pets:
            "p🐶"
        case .magicalSexShift:
            "🔞"
        case .educational:
            "👩‍🏫"
        case .idolsFemale:
            "💃"
        case .idolsMale:
            "🕺"
        }
    }
}

enum Role: String, Codable, CaseIterable, Identifiable {
    case art = "Art"
    case story = "Story"
    case storyArt = "Story & Art"
    
    var id: Self { self }
}

enum Status: String, Codable, CaseIterable, Identifiable {
    case currentlyPublishing = "currently_publishing"
    case finished = "finished"
    case onHiatus = "on_hiatus"
    case discontinued = "discontinued"

    var id: Self { self }
}
