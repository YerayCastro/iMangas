//
//  URL.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import Foundation

let url = URL(string: "https://mymanga-acacademy-5607149ebe3d.herokuapp.com/")!
let token = "sLGH38NhEJ0_anlIWwhsz1LarClEohiAHQqayF0FY"
extension URL {
    static let urlManga = url.appending(path: "list/mangas")
    static let containsManga = url.appending(path: "search/mangasContains")
    static let urlGenres = url.appending(path: "list/mangaByGenre")
    static let urlDemographic = url.appending(path: "list/mangaByDemographic")
    static let urlTheme = url.appending(path: "list/mangaByTheme")
    static let manga = url.appending(path: "/mangas")
    static let bestMangas = url.appending(path: "bestMangas")
    
    static func mangaByGenre(_ genre: String) -> URL {
        urlGenres.appending(path: genre)
    }
    static func mangaByTheme(_ theme: String) -> URL {
        urlGenres.appending(path: theme)
    }
    static func mangaByDemographic(_ demographic: String) -> URL {
        urlGenres.appending(path: demographic)
    }
}
