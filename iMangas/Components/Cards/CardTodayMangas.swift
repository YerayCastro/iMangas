//
//  CardTodayMangas.swift
//  iMangas
//
//  Created by Yery Castro on 14/10/25.
//

import SwiftUI

struct CardTodayMangas: View {
    @State private var mangas: [Manga] = []
    let manga: Manga
    var body: some View {
        AsyncImage(url: manga.formattedMP) { phase in
            switch phase {
            case .empty:
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(.gray, lineWidth: 1)
                    .fill(.clear)
                    .frame(width: 380, height: 380)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            case .success(let image):
                    ZStack(alignment: .bottom) {
                        image
                            .resizable()
                            .frame(width: 390, height: 390)
                        VStack(alignment: .leading) {
                            Text(manga.title)
                                .font(.caption)
                                .bold()
                                .accessibilityLabel(manga.title)
                        }
                        .minimumScaleFactor(0.5)
                        .padding(.horizontal, 5)
                        .frame(width: 390, height: 50)
                        .blurredBackground()
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            case .failure:
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(.gray, lineWidth: 1)
                    .fill(.clear)
                    .frame(width: 390, height: 390)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    CardTodayMangas(manga: .test)
}
