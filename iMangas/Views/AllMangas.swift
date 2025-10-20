//
//  AllMangas.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import SwiftUI

struct AllMangas: View {
    @State private var vm = MangasVM()
    private var items = GridItem(.adaptive(minimum: 180))
    @Namespace private var navigationNamespace
    var body: some View {
            ScrollView {
                VStack {
                    LazyVGrid(columns: [items]) {
                        ForEach(vm.mangas.mangas) { manga in
                            NavigationLink {
                               MangaDetail(manga: manga, navigationNamespace: navigationNamespace)
                                    .navigationTransition(.zoom(sourceID: manga, in: navigationNamespace))
                            } label: {
                                Card(manga: manga)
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
                .navigationTitle("All mangas")
                .accessibilityLabel("All mangas")
                .navigationBarTitleDisplayMode(.inline)
            }
            .appGradientBackground()
            
            
        
    }
}

#Preview {
    NavigationStack {
        AllMangas()
            .environment(MangasVM.preview)
    }
}
