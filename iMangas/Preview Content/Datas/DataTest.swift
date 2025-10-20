//
//  DataTest.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import Foundation

extension MangasVM {
    static let preview = MangasVM(network: DataTest())
}

struct DataTest: DataInteractor {
    
    let url = Bundle.main.url(forResource: "testMangas", withExtension: "json")!
    let urlMangasByGenre = Bundle.main.url(forResource: "testMangasByGenre", withExtension: "json")!
    let urlMangasByTheme = Bundle.main.url(forResource: "testMangasByTheme", withExtension: "json")!
    let urlMangasByDemographic = Bundle.main.url(forResource: "testMangasByDemographic", withExtension: "json")!
    
    func bestMangas(url: URL) async throws -> [Manga] {
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(MangaResponse.self, from: data).items
    }
    func demographicMangas(demographic: Demographics) async throws -> [Manga] {
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(MangaResponse.self, from: data).items
    }
    func genresMangas(genre: Genres) async throws -> [Manga] {
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(MangaResponse.self, from: data).items
    }
    func getMangas(page: Int) async throws -> [Manga] {
        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .formatted(.dateFormat)
        return try decoder.decode(MangaResponse.self, from: data).items
    }
    func searchMangas(page: Int, contain: String) async throws -> [Manga] {
        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .formatted(.dateFormat)
        return try decoder.decode(MangaResponse.self, from: data).items
    }
    func themesMangas(theme: Themes) async throws -> [Manga] {
        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .formatted(.dateFormat)
        return try decoder.decode(MangaResponse.self, from: data).items
    }
    func mangasByTheme(url: URL, theme: Themes) async throws -> [Manga] {
        let data = try Data(contentsOf: urlMangasByTheme)
        return try JSONDecoder().decode(MangaResponse.self, from: data).items
    }
    func mangasByGenre(url: URL, genre: Genres) async throws -> [Manga] {
        let data = try Data(contentsOf: urlMangasByGenre)
        return try JSONDecoder().decode(MangaResponse.self, from: data).items
    }
    func mangasByDemographic(url: URL, demographic: Demographics) async throws -> [Manga] {
        let data = try Data(contentsOf: urlMangasByDemographic)
        return try JSONDecoder().decode(MangaResponse.self, from: data).items
    }
}

extension Manga {
    static let test = Manga(chapters: 15,
                            score: 6.87,
                            mainPicture: "\"https://cdn.myanimelist.net/images/manga/2/127145l.jpg\"",
                            background: "",
                            url: "\"https://myanimelist.net/manga/5210/Stigmata__Sekiren_no_Seija\"",
                            endDate: Date.now,
                            genres: [Genre(id: "4312867C-1359-494A-AC46-BADFD2E1D4CD", genre: .drama)],
                            title: "Stigmata: Sekiren no Seija",
                            titleEnglish: "",
                            authors: [Author(firstName: "Ya Seong", lastName: "Ko", id: "978C46B6-EABB-4924-BFE0-A341AFFAF46C", role: .art)],
                            sypnosis: "The end of the Holy War.\n\nThe Pope, in an effort to suppress the remaining eye-witnesses who oppose his power, demands that a gag order be enforced regarding “the miracle” that brought the war to an end: the appearance of the five who bore the stigmata - the Holy Marks - the marks of God.\n\n10 years later...\n\nThe diabolic faction that opposed the Vatican’s power and brought about the Holy War has awakened again and has begun assassinating the once-admired heroes of the Holy War. The Vatican has refused to acknowledge the situation, treating each incident as nothing more than simple coincidence, but in the years that have passed since the Holy War ended, the Pope has been rumored to have created an occult organization called RADEM, whose orders are to fight demons though they seem to have another mission - a much more obscure mission...\n\nThe Cardinal calls for an assembly of the region’s clergymen in the name of the Pope to discuss the situation, and to that end, an ambitious nun named Sister Rose is sent to the Teatela Province on a mission to locate Father Gabriel Iota - a priest suspected of possessing a very strong Holy Power...\n\n(Source: Cireus-Scanlations)",
                            startDate: Date.now,
                            themes: [Theme(id: "3373890E-8E6C-4AB8-A190-FEC6E8C7369D", theme: .school)],
                            demographics: [Demographic(demographic: .shounen, id: "5E05BBF1-A72E-4231-9487-71CFE508F9F9")],
                            volumes: 3,
                            id: 5210,
                            status: .finished,
                            titleJapanese: "STIGMATA 〜赤煉の聖者〜")
}
