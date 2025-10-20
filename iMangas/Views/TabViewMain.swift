//
//  TabViewMain.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import SwiftUI

struct TabViewMain: View {
    @State private var viewModel = MangasVM()
    @State private var selectedTab = EnumTabSelected.mangas
    @Namespace private var navigationNamespace
    var body: some View {
        @Bindable var viewModel = viewModel
        Group {
            if viewModel.search.isEmpty {
                TabView(selection: $selectedTab) {
                    Tab(value: .mangas) {
                        NavigationStack {
                            MainMangas()
                        }
                    } label: {
                        Image(systemName: "book")
                    }
                    .accessibilityLabel("mangas")
                    Tab(value: .favorites) {
                        NavigationStack {
                            FavoriteMangas()
                        }
                    } label: {
                        Image(systemName: "heart")
                    }
                    .accessibilityLabel("favorites")
                    Tab(value: .search, role: .search) {
                        NavigationStack {
                            SearchMangas()
                        }
                    } label: {
                        Image(systemName: "magnifyingglass")
                    }
                    .accessibilityLabel("search")
                }
                .tabBarMinimizeBehavior(.onScrollDown)
                
            } else {
                NavigationStack  {
                    List {
                        ForEach(viewModel.mangas.mangas) { manga in
                            MangaSearchRow(manga: manga)
                                .task {
                                    viewModel.mangas.mangas = viewModel.sortMangasByScore(mangas: viewModel.mangas.mangas)
                                }
                                .task {
                                    viewModel.siguientePagina(manga: manga)
                                }
                            
                        }
                        .listStyle(.plain)
                        .listRowBackground(Color.clear)
                    }
                    .scrollContentBackground(.hidden)
                    .appGradientBackground()
                }
            }
        }
        .searchable(text: $viewModel.search, prompt: "Search manga")
        .accessibilityLabel("Search manga")
        .onChange(of: viewModel.search) { oldValue, newValue in
            Task {
                await viewModel.getMangasBySearch()
            }
        }
        .alert("System Alert", isPresented: $viewModel.showAlert) { } message: {
            Text(viewModel.msg)
                .accessibilityLabel(viewModel.msg)
        }
    }
}

#Preview {
    TabViewMain()
        .environment(MangasVM.preview)
}
