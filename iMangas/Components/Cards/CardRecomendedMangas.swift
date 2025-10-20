//
//  CardRecomendedMangas.swift
//  iMangas
//
//  Created by Yery Castro on 11/10/25.
//

import SwiftUI

struct CardRecomendedMangas: View {
    @State private var mangas: [Manga] = []
    let manga: Manga
    var body: some View {
        AsyncImage(url: manga.formattedMP) { phase in
            switch phase {
            case .empty:
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(.gray, lineWidth: 1)
                    .fill(.clear)
                    .frame(width: 280, height: 150)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            case .success(let image):
                    ZStack(alignment: .bottom) {
                        image
                            .resizable()
                            .frame(width: 280, height: 150)
                        VStack(alignment: .leading) {
                            Text(manga.title)
                                .font(.caption)
                                .bold()
                                .accessibilityLabel(manga.title)
                        }
                        .minimumScaleFactor(0.5)
                        .padding(.horizontal, 5)
                        .frame(width: 280, height: 35)
                        .blurredBackground()
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            case .failure:
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(.gray, lineWidth: 1)
                    .fill(.clear)
                    .frame(width: 280, height: 150)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    CardRecomendedMangas(manga: .test)
}
