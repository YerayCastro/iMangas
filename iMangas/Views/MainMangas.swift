//
//  MainMangas.swift
//  iMangas
//
//  Created by Yery Castro on 11/10/25.
//

import SwiftUI

struct MainMangas: View {
    @State private var vm = MangasVM()
    @Namespace private var navigationNamespace
    @State private var featured: [Manga] = []
    @State private var today: [Manga] = []
    var body: some View {
        NavigationStack {
            ScrollView {
                MangaTodaySection(mangas: today, navigationNamespace: navigationNamespace)
                MangaBestSection()
                AllMangasSection()
                MangaRecomendedSection(mangas: featured, navigationNamespace: navigationNamespace)
            }
            .appGradientBackground()
            .navigationTitle("iMangas")
            .task {
                pickFeaturedIfNeeded()
                pickTodayIfNeeded()
            }
            .onChange(of: vm.mangas.mangas) { oldValue, newValue in
                pickFeaturedIfNeeded(force: true)
                pickTodayIfNeeded(force: true)
            }
            
        }
    }
}

#Preview {
    MainMangas()
        .environment(MangasVM.preview)
}
extension MainMangas {
     func pickFeaturedIfNeeded(force: Bool = false) {
        if !force, !featured.isEmpty { return }
        let all = vm.mangas.mangas
        guard !all.isEmpty else {
            featured = []
            return
        }
        let withImages = all.filter { $0.formattedMP != nil }
        let source = withImages.isEmpty ? all : withImages
        featured = Array(source.shuffled().prefix(min(10, source.count)))
    }
}
extension MainMangas {
     func pickTodayIfNeeded(force: Bool = false) {
        if !force, !today.isEmpty { return }
        let all = vm.mangas.mangas
        guard !all.isEmpty else {
            today = []
            return
        }
        let withImages = all.filter { $0.formattedMP != nil }
        let source = withImages.isEmpty ? all : withImages
        today = Array(source.shuffled().prefix(min(1, source.count)))
    }
}
