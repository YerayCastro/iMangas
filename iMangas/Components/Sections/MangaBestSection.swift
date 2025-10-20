//
//  MangaBestSection.swift
//  iMangas
//
//  Created by Yery Castro on 11/10/25.
//

import SwiftUI

struct MangaBestSection: View {
    @State private var viewModel = MangasVM()
    @State private var items = GridItem(.flexible(minimum: 180, maximum: 320))
    @Namespace private var navigationNamespace
    var body: some View {
        NavigationStack {
            NavigationLink {
                BestMangas()
            } label: {
                NavigationHeader(title: "Best mangas", icon: "chevron.forward")
                    .accessibilityLabel("Best mangas")
            }
            .buttonStyle(.plain)
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(rows: [items]) {
                    ForEach(viewModel.sortMangasByScore(mangas: viewModel.mangas.mangas)) { manga in
                        NavigationLink {
                            MangaDetail(manga: manga, navigationNamespace: navigationNamespace)
                                .navigationTransition(.zoom(sourceID: manga, in: navigationNamespace))
                        } label: {
                            CardBestMangas(manga: manga)
                                .matchedTransitionSource(id: manga, in: navigationNamespace)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    MangaBestSection()
}
