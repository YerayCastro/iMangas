//
//  MangaDemographicSection.swift
//  iMangas
//
//  Created by Yery Castro on 6/10/25.
//

import SwiftUI

struct MangaDemographicSection: View {
    @State private var viewModel = MangasVM()
    @State private var items = GridItem(.flexible(minimum: 100, maximum: 180))
    @Namespace private var navigationNamespace
    var body: some View {
        NavigationStack {
            ScrollView(.horizontal, showsIndicators: false) {
                HeaderSection(title: "Demographics")
                    .accessibilityLabel("Demographics")
                LazyHGrid(rows: [items, items]) {
                    ForEach(Demographics.allCases) { demographic in
                        NavigationLink {
                            MangasDemographics(demographic: demographic, navigationNamespace: navigationNamespace)
                                .navigationTransition(.zoom(sourceID: demographic, in: navigationNamespace))
                        } label: {
                            MangaSectionCard(color: demographic.color, title: demographic.rawValue, icon: demographic.emoji)
                                .matchedTransitionSource(id: demographic, in: navigationNamespace)
                        }
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    MangaDemographicSection()
        .environment(MangasVM.preview)
}
