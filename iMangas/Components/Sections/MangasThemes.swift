//
//  MangasThemes.swift
//  iMangas
//
//  Created by Yery Castro on 10/10/25.
//

import SwiftUI

struct MangasThemes: View {
    @State private var viewModel = MangasVM()
    let theme: Themes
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
        .navigationTitle(theme.rawValue.capitalized)
        .accessibilityLabel(theme.rawValue)
        .navigationBarTitleDisplayMode(.inline)
        .appGradientBackground()
        .task {
            await viewModel.getMangasByTheme(theme: theme)
        }
    }
}

#Preview {
    @Previewable @Namespace var navigationNamespace
    NavigationStack {
        MangasThemes(theme: .adultCast, navigationNamespace: navigationNamespace)
            .environment(MangasVM.preview)
    }
}
