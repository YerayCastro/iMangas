//
//  MangaFavoriteRow.swift
//  iMangas
//
//  Created by Yery Castro on 4/10/25.
//

import SwiftUI
import SwiftData
struct MangaFavoriteRow: View {
    @State private var viewModel = MangasVM()
    var favorite: Favorite
    var body: some View {
        HStack {
            AsyncImage(url: favorite.image) { phase in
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
                Text(favorite.title)
                    .font(.body)
                    .accessibilityLabel(favorite.title)
                HStack {
                    Text((favorite.score.formatted(.number)))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .accessibilityLabel(favorite.score.formatted(.number))
                    Image(systemName: "star")
                        .symbolVariant(.fill)
                        .font(.caption)
                        .foregroundStyle(.yellow.gradient)
                }

            }
            .padding(.bottom)
        }
    }
}

#Preview(traits: .sampleData) {
    NavigationStack {
        MangaFavoriteRow(favorite: Favorite(id: 1, image: URL(string: "https://cdn.myanimelist.net/images/manga/1/157897l.jpg"), title: "Berserk", score: 9.47))
            .environment(MangasVM.preview)
    }
        
}
