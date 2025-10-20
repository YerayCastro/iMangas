//
//  MangaRecomendedSection.swift
//  iMangas
//
//  Created by Yery Castro on 12/10/25.
//

import SwiftUI

struct MangaRecomendedSection: View {
    let mangas: [Manga]
    let navigationNamespace: Namespace.ID
    @State private var items = GridItem(.flexible(minimum: 150, maximum: 280))

    var body: some View {
        let featured = Array(mangas.filter { $0.formattedMP != nil }.shuffled().prefix(10))
        HStack {
            Text("Recomended mangas")
                .bold()
                .font(.headline)
                .padding(.horizontal, 20)
                .accessibilityLabel("Recomended mangas")
            Spacer()
        }
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHGrid(rows: [items]) {
                ForEach(featured) { manga in
                    NavigationLink {
                        MangaDetail(manga: manga, navigationNamespace: navigationNamespace)
                            .navigationTransition(.zoom(sourceID: manga, in: navigationNamespace))
                    } label: {
                        CardRecomendedMangas(manga: manga)
                            .matchedTransitionSource(id: manga, in: navigationNamespace)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding()
    }
}

#Preview {
    @Previewable @Namespace var navigationNamespace
    @Previewable var mangas: [Manga] = []
     NavigationStack {
         MangaRecomendedSection(mangas: mangas, navigationNamespace: navigationNamespace)
            .environment(MangasVM.preview)
    }
}


