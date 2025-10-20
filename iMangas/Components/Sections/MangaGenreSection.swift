//
//  MangaGenreSection.swift
//  iMangas
//
//  Created by Yery Castro on 6/10/25.
//

import SwiftUI

struct MangaGenreSection: View {
    @State private var viewModel = MangasVM()
    @State private var items = GridItem(.flexible(minimum: 100, maximum: 180))
    @Namespace private var navigationNamespace
    var body: some View {
        NavigationStack {
            ScrollView(.horizontal, showsIndicators: false) {
                HeaderSection(title: "Genres")
                    .accessibilityLabel("Genres")
                LazyHGrid(rows: [items, items]) {
                    ForEach(Genres.allCases) { genre in
                        NavigationLink {
                            MangasGenres(genre: genre, navigationNamespace: navigationNamespace)
                                .navigationTransition(.zoom(sourceID: genre, in: navigationNamespace))
                        } label: {
                            MangaSectionCard(color: genre.color, title: genre.rawValue, icon: genre.emoji)
                                .matchedTransitionSource(id: genre, in: navigationNamespace)
                        }
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    MangaGenreSection()
        .environment(MangasVM.preview)
}
