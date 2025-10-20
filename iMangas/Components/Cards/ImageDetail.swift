//
//  ImageDetail.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import SwiftUI

struct ImageDetail: View {
    let manga: Manga
    var body: some View {
        AsyncImage(url: manga.formattedMP) { phase in
            switch phase {
            case .empty:
                ProgressView("Loading...")
            case .success(let image):
                VStack {
                    ZStack(alignment: .bottom) {
                        image
                            .resizable()
                            .scaledToFit()
                        VStack {
                            Text(manga.title)
                                .font(.headline)
                            if !manga.genres.isEmpty {
                                Text("· " + manga.genres.map { $0.genre.rawValue }.joined(separator: " · "))
                                    .font(.footnote)
                                    .bold()
                                    .accessibilityLabel(Text("· " + manga.genres.map { $0.genre.rawValue }.joined(separator: " · "))
)
                            }
                            Text(manga.sypnosis ?? "No synopsis available.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .lineLimit(2)
                                .accessibilityLabel(manga.sypnosis ?? "No synopsis available.")
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .blurredBackground()
                    }
                }
                
            case .failure:
                ProgressView("Loading...")
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    ImageDetail(manga: .test)
}
