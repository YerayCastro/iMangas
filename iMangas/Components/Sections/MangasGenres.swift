//
//  MangasGenres.swift
//  iMangas
//
//  Created by Yery Castro on 7/10/25.
//

import SwiftUI

struct MangasGenres: View {
    @State private var viewModel = MangasVM()
    let genre: Genres
    let navigationNamespace: Namespace.ID
    var body: some View {
        NavigationStack {
            List(viewModel.mangas.mangas) { manga in
               MangaSearchRow(manga: manga)
                    .task {
                        viewModel.siguientePagina(manga: manga)
                    }
            }
            .scrollContentBackground(.hidden)
            
        }
        .navigationTitle(genre.rawValue.capitalized)
        .accessibilityLabel(genre.rawValue)
        .navigationBarTitleDisplayMode(.inline)
        .appGradientBackground()
        .task {
            await viewModel.getMangasByGenre(genre: genre)
        }
    }
}

#Preview {
    @Previewable @Namespace var navigationNamespace
    NavigationStack {
        MangasGenres(genre: .erotica, navigationNamespace: navigationNamespace)
            .environment(MangasVM.preview)
    }
}

