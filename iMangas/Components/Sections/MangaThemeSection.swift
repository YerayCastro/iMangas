//
//  MangaThemeSection.swift
//  iMangas
//
//  Created by Yery Castro on 6/10/25.
//

import SwiftUI

struct MangaThemeSection: View {
    @State private var viewModel = MangasVM()
    @State private var items = GridItem(.flexible(minimum: 100, maximum: 180))
    @Namespace private var navigationNamespace
    var body: some View {
        NavigationStack {
            ScrollView(.horizontal, showsIndicators: false) {
                HeaderSection(title: "Themes")
                    .accessibilityLabel("Themes")
                LazyHGrid(rows: [items, items]) {
                    ForEach(Themes.allCases) { theme in
                        NavigationLink {
                            MangasThemes(theme: theme, navigationNamespace: navigationNamespace)
                                .navigationTransition(.zoom(sourceID: theme, in: navigationNamespace))
                        } label: {
                            MangaSectionCard(color: theme.color, title: theme.rawValue, icon: theme.emoji)
                                .matchedTransitionSource(id: theme, in: navigationNamespace)
                        }
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    MangaThemeSection()
        .environment(MangasVM.preview)
}
