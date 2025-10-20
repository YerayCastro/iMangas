//
//  BestMangas.swift
//  iMangas
//
//  Created by Yery Castro on 6/10/25.
//

import SwiftUI

struct BestMangas: View {
    @State private var vm = MangasVM()
    private var items = GridItem(.adaptive(minimum: 180))
    @Namespace private var navigationNamespace
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    LazyVGrid(columns: [items]) {
                        ForEach(vm.sortMangasByScore(mangas: vm.mangas.mangas)) { manga in
                            NavigationLink {
                                MangaDetail(manga: manga, navigationNamespace: navigationNamespace)
                                    .navigationTransition(.zoom(sourceID: manga, in: navigationNamespace))
                            } label: {
                                CardBestMangas2(manga: manga)
                                    .matchedTransitionSource(id: manga, in: navigationNamespace)
                            }
                            .buttonStyle(.plain)
                            .task {
                                vm.siguientePagina(manga: manga)
                            }
                        }
                    }
                    .padding()
                }
                .ignoresSafeArea()
                .navigationTitle("Best mangas")
                .accessibilityLabel("Best mangas")
                .navigationBarTitleDisplayMode(.inline)
            }
            .appGradientBackground()
        }
    }
}

#Preview {
    NavigationStack {
        BestMangas()
            .environment(MangasVM.preview)
    }
}

