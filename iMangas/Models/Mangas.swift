//
//  Mangas.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import Foundation

struct MangaResponse: Codable {
    let metadata: Metadata
    let items: [Manga]
}

struct Metadata: Codable {
    let per: Int
    let total: Int
    let page: Int
}

struct Manga: Codable, Identifiable, Hashable {
    let chapters: Int?
    let score: Double
    let mainPicture: String?
    let background: String?
    let url: String?
    let endDate: Date?
    let genres: [Genre]
    let title: String
    let titleEnglish: String?
    let authors: [Author]
    let sypnosis: String?
    let startDate: Date?
    let themes: [Theme]
    let demographics: [Demographic]
    let volumes: Int?
    let id: Int
    let status: Status
    let titleJapanese: String?
    
    var endDateFormatted: String {
        if let endDate {
            return endDate.formatted(date: .numeric, time: .omitted)
        }
        return "No disponible"
    }
    
    var startDateFormatted: String {
        if let startDate {
            return startDate.formatted(date: .numeric, time: .omitted)
        }
        return "No disponible"
    }
    
    var formattedMP: URL? {
        let formattedPURL = mainPicture?.trimmingCharacters(in: CharacterSet(charactersIn: "\""))
        return URL(string: "\(formattedPURL ?? "")")
    }
    
    var formattedURL: URL? {
        let formattedUrl = url?.trimmingCharacters(in: CharacterSet(charactersIn: "\""))
        return URL(string: "\(formattedUrl ?? "")")
    }
    
    var scoreD: String {
        score.formatted(.number.precision(.fractionLength(2)))
    }
}

