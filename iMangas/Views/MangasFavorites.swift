//
//  MangasFavoritos.swift
//  iMangas
//
//  Created by Yery Castro on 2/10/25.
//

import SwiftUI
import SwiftData

struct FavoriteMangas: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = MangasVM() 
    @Query(sort: [SortDescriptor(\Favorite.title, order: .forward)]) private var favorites: [Favorite]

    var body: some View {
        Group {
            if  favorites.isEmpty {
                ContentUnavailableView("There are no favorite mangas", systemImage: "book", description: Text("Please add your favorite mangas to the manga detail."))
            } else {
                List {
                    ForEach(favorites) { favorito in
                        MangaFavoriteRow(favorite: favorito)
                    }
                    .onDelete { offsets in
                        viewModel.deleteFavorites(at: offsets, from: favorites, context: modelContext)
                    }
                }
                .toolbar { EditButton() }
            }
        }
        .navigationTitle("Favorites")
    }
}

#Preview(traits: .sampleData) {
    NavigationStack {
        FavoriteMangas()
            .environment(MangasVM.preview)
    }
        
}
