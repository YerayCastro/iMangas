//
//  Network.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import Foundation

protocol DataInteractor {
    func getMangas(page: Int) async throws -> [Manga]
    func searchMangas(page: Int, contain: String) async throws -> [Manga]
    func genresMangas(genre: Genres) async throws -> [Manga]
    func demographicMangas(demographic: Demographics) async throws -> [Manga]
    func themesMangas(theme: Themes) async throws -> [Manga]
    func bestMangas(url: URL) async throws -> [Manga]
    func mangasByGenre(url: URL, genre: Genres) async throws -> [Manga]
    func mangasByTheme(url: URL, theme: Themes) async throws -> [Manga]
    func mangasByDemographic(url: URL, demographic: Demographics) async throws -> [Manga]
}

struct Network: DataInteractor {
    
    func postJSON(request: URLRequest, status: Int = 200) async throws {
        let (_, response) = try await URLSession.shared.getData(request: request)
        if response.statusCode != status {
            throw NetworkError.statusCode(response.statusCode)
        }
    }

    func mangasByGenre(url: URL, genre: Genres) async throws -> [Manga] {
        try await getJSON(request: .getMangasByGenre(url: url, genre: genre), type: MangaResponse.self).items
    }
    func mangasByTheme(url: URL, theme: Themes) async throws -> [Manga] {
        try await getJSON(request: .getMangasByTheme(url: url, theme: theme), type: MangaResponse.self).items
    }
    func mangasByDemographic(url: URL, demographic: Demographics) async throws -> [Manga] {
        try await getJSON(request: .getMangasByDemographic(url: url, demographic: demographic), type: MangaResponse.self).items
    }
    func getMangas(page: Int) async throws -> [Manga] {
        try await getJSON(request: .getC(url: .urlManga, page: page), type: MangaResponse.self).items
    }
    
    func searchMangas(page: Int, contain: String) async throws -> [Manga] {
        try await getJSON(request: .getC(url: .containsManga, page: page, per: 10, contain: contain), type: MangaResponse.self).items
    }

    func genresMangas(genre: Genres) async throws -> [Manga] {
        try await getJSON(request: .getGenres(url: .urlGenres, genre: genre), type: MangaResponse.self).items
    }
    
    func demographicMangas(demographic: Demographics) async throws -> [Manga] {
        try await getJSON(request: .getDemographics(url: .urlDemographic, demographic: demographic), type: MangaResponse.self).items
    }
    
    func themesMangas(theme: Themes) async throws -> [Manga] {
        try await getJSON(request: .getThemes(url: .urlTheme, theme: theme), type: MangaResponse.self).items
    }
    func bestMangas(url: URL) async throws -> [Manga] {
        try await getJSON(request: .getBestMangas(url: .bestMangas), type: MangaResponse.self).items
    }
}

