//
//  MangaTodaySection.swift
//  iMangas
//
//  Created by Yery Castro on 14/10/25.
//

import SwiftUI

struct MangaTodaySection: View {
    let mangas: [Manga]
    let navigationNamespace: Namespace.ID
    @State private var items = GridItem(.flexible(minimum: 380, maximum: 380))
    
    var body: some View {
        let featured = Array(mangas.filter { $0.formattedMP != nil }.shuffled().prefix(10))
        HStack {
            Text("Manga of the day")
                .bold()
                .font(.headline)
                .padding(.horizontal, 20)
                .accessibilityLabel("Manga of the day")
            Spacer()
        }
        LazyHGrid(rows: [items]) {
            ForEach(featured) { manga in
                NavigationLink {
                    MangaDetail(manga: manga, navigationNamespace: navigationNamespace)
                        .navigationTransition(.zoom(sourceID: manga, in: navigationNamespace))
                } label: {
                    CardTodayMangas(manga: manga)
                        .matchedTransitionSource(id: manga, in: navigationNamespace)
                }
                .buttonStyle(.plain)
            }
        }
        .padding()
    }
}

#Preview {
    @Previewable @Namespace var navigationNamespace
    @Previewable var mangas: [Manga] = []
    NavigationStack {
        MangaTodaySection(mangas: mangas, navigationNamespace: navigationNamespace)
            .environment(MangasVM.preview)
    }
}
