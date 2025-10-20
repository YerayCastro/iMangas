//
//  MangaSearchRow.swift
//  iMangas
//
//  Created by Yery Castro on 7/10/25.
//

import SwiftUI

struct MangaSearchRow: View {
    @State private var vm = MangasVM()
    let manga: Manga
    @Namespace private var navigationNamespace
    var body: some View {
        NavigationStack {
            NavigationLink {
                MangaDetail(manga: manga, navigationNamespace: navigationNamespace)
                    .navigationTransition(.zoom(sourceID: manga, in: navigationNamespace))
            } label: {
                HStack {
                    AsyncImage(url: manga.formattedMP) { phase in
                        switch phase {
                        case .empty:
                            ProgressView("Loading...")
                        case .success(let image):
                            image
                                .resizable()
                                .frame(width: 60, height: 60)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                        case .failure:
                            RoundedRectangle(cornerRadius: 16)
                                .strokeBorder(.gray, lineWidth: 1)
                                .fill(.clear)
                                .frame(width: 60, height: 60)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        @unknown default:
                            EmptyView()
                        }
                    }
                    VStack(alignment: .leading) {
                        Text(manga.title)
                            .font(.body)
                            .accessibilityLabel(manga.title)
                        HStack {
                            Text("\(manga.score.formatted(.number))")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .accessibilityLabel("\(manga.score.formatted(.number))")
                            Image(systemName: "star")
                                .symbolVariant(.fill)
                                .font(.caption)
                                .foregroundStyle(.yellow.gradient)
                        }

                    }
                    .padding(.bottom)
                }
            }
            .buttonStyle(.plain)
            .matchedTransitionSource(id: manga, in: navigationNamespace)
            
        }
        
    }
}

#Preview {
    MangaSearchRow(manga: .test)
        .environment(MangasVM.preview)
}
