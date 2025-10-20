//
//  MangasDemographics.swift
//  iMangas
//
//  Created by Yery Castro on 10/10/25.
//

import SwiftUI

struct MangasDemographics: View {
    @State private var viewModel = MangasVM()
    let demographic: Demographics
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
        .navigationTitle(demographic.rawValue.capitalized)
        .accessibilityLabel(demographic.rawValue)
        .navigationBarTitleDisplayMode(.inline)
        .appGradientBackground()
        .task {
            await viewModel.getMangasByDemographic(demographic: demographic)
        }
    }
}

#Preview {
    @Previewable @Namespace var navigationNamespace
    NavigationStack {
        MangasDemographics(demographic: .josei, navigationNamespace: navigationNamespace)
            .environment(MangasVM.preview)
    }
}


