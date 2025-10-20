//
//  AllMangasSection.swift
//  iMangas
//
//  Created by Yery Castro on 11/10/25.
//

import SwiftUI

struct AllMangasSection: View {
    @State private var viewModel = MangasVM()
    @State private var items = GridItem(.flexible(minimum: 100, maximum: 180), spacing: 20)
    @Namespace private var navigationNamespace
    var body: some View {
        NavigationStack {
            NavigationLink {
                AllMangas()
            } label: {
                NavigationHeader(title: "All mangas", icon: "chevron.forward")
                    .accessibilityLabel("All mangas")
            }
            .buttonStyle(.plain)
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(rows: [items, items]) {
                    ForEach(viewModel.mangas.mangas) { manga in
                        NavigationLink {
                            MangaDetail(manga: manga, navigationNamespace: navigationNamespace)
                                .navigationTransition(.zoom(sourceID: manga, in: navigationNamespace))
                        } label: {
                            Card(manga: manga)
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
    AllMangasSection()
}
