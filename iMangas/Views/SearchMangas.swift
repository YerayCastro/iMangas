//
//  SearchMangas.swift
//  iMangas
//
//  Created by Yery Castro on 6/10/25.
//

import SwiftUI

struct SearchMangas: View {
    @State private var viewModel = MangasVM()
    @Namespace private var navigationNamespace
    var body: some View {
        @Bindable var vm = viewModel
        ScrollView {
            VStack {
                MangaGenreSection()
                MangaThemeSection()
                MangaDemographicSection()
            }
        }
        .navigationTitle("Search")
        .accessibilityLabel("Search")
        .appGradientBackground()
    }
}

#Preview {
    NavigationStack {
        SearchMangas()
            .environment(MangasVM.preview)
    }
}
