//
//  MangasVM.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import Foundation
import Observation
import SwiftData

@Observable
final class MangasVM {
    let network: DataInteractor
    var mangas = MangaModelLogic()
    var showAlert = false
    var msg = ""
    var deleteAlert = false
    var mangaDelete: Manga?
    var favoritos: [Favorite] = []
    var currentPage = 1
    var search: String = ""
    var authors: [Author] = []
    var mangaSearch: [Manga] = []

    
    init(network: DataInteractor = Network()) {
        self.network = network
        
        Task { await getMangas() }
    }
    
    func getMangas() async {
        do {
            let mangs = try await network.getMangas(page: currentPage)
            await MainActor.run {
                mangas.mangas += mangs
            }
        } catch {
            await MainActor.run {
                self.msg = "\(error)"
                self.showAlert.toggle()
            }
        }
    }
    func getMangasByGenre(genre: Genres) async {
        do {
            await MainActor.run {
                mangas.mangas = []
            }
            let mangs = try await network.mangasByGenre(url: .urlGenres, genre: genre)
            await MainActor.run {
                mangas.mangas = mangs
            }
        } catch {
            await MainActor.run {
                self.msg = "\(error)"
                self.showAlert.toggle()
            }
        }
    }
    func getMangasByTheme(theme: Themes) async {
        do {
            await MainActor.run {
                mangas.mangas = []
            }
            let mangs = try await network.mangasByTheme(url: .urlTheme, theme: theme)
            await MainActor.run {
                mangas.mangas = mangs
            }
        } catch {
            await MainActor.run {
                self.msg = "\(error)"
                self.showAlert.toggle()
            }
        }
    }
    func getMangasByDemographic(demographic: Demographics) async {
        do {
            await MainActor.run {
                mangas.mangas = []
            }
            let mangs = try await network.mangasByDemographic(url: .urlDemographic, demographic: demographic)
            await MainActor.run {
                mangas.mangas = mangs
            }
        } catch {
            await MainActor.run {
                self.msg = "\(error)"
                self.showAlert.toggle()
            }
        }
    }
    func getMangasBySearch() async {
        guard !search.isEmpty else {
            await MainActor.run {
                mangas.mangas.removeAll()
            }
            currentPage = 1
            await getMangas()
            return
        }
        do {
            await MainActor.run {
                mangas.mangas = []
            }
            let mangs = try await network.searchMangas(page: currentPage, contain: search)
            await MainActor.run {
                mangas.mangas = mangs
            }
        } catch {
            await MainActor.run {
                self.msg = "\(error)"
                self.showAlert.toggle()
            }
        }
    }
    
    func sortMangasByScore(mangas: [Manga]) -> [Manga] {
        return mangas.sorted { $0.score > $1.score }
    }
    
    @discardableResult
    func addFavorite(manga: Manga, modelContext: ModelContext)  -> Bool {
        do {
            let fav = Favorite(id: manga.id, image: manga.formattedMP, title: manga.title, score: manga.score)
            modelContext.insert(fav)
            try modelContext.save()
            
            if !favoritos.contains(where: { $0.id == manga.id }) {
                favoritos.append(fav)
            }
        } catch {
            self.msg = "\(error)"
            self.showAlert.toggle()
            
        }
        return true
    }
    func deleteFavorites(at offsets: IndexSet, from favorites: [Favorite], context: ModelContext) {
        do {
            for index in offsets {
                let fav = favorites[index]
                context.delete(fav)
            }
            try context.save()
        } catch {
            self.msg = "\(error)"
            self.showAlert.toggle()
        }
    }
    func ultimoItem(manga: Manga) -> Bool {
        mangas.mangas.last?.id == manga.id
    }
    
    func siguientePagina(manga: Manga) {
        if ultimoItem(manga: manga) {
            currentPage += 1
            Task {
                search.isEmpty ? await getMangas() : await buscarMangas()
            }
        }
    }
    
    func buscarMangas() async {
        guard !search.isEmpty else {
            await MainActor.run {
                mangas.mangas.removeAll()
            }
            currentPage = 1
            await getMangas()
            return
        }
        
        do {
            let manga = try await network.searchMangas(page: currentPage, contain: search)
            await MainActor.run {
                if currentPage == 1 {
                    mangas.mangas.removeAll()
                }
                mangas.mangas += manga
            }
        } catch {
            print(error)
        }
    }
    
    func updateSearch(_ newSearch: String) {
        currentPage = 1
        search = newSearch
    }
}

