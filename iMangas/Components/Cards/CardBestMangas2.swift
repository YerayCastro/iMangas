//
//  CardBestMangas2.swift
//  iMangas
//
//  Created by Yery Castro on 11/10/25.
//

import SwiftUI

struct CardBestMangas2: View {
    let manga: Manga
    var body: some View {
        AsyncImage(url: manga.formattedMP) { phase in
            switch phase {
            case .empty:
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(.gray, lineWidth: 1)
                    .fill(.clear)
                    .frame(width: 150, height: 180)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            case .success(let image):
                    ZStack(alignment: .bottom) {
                        image
                            .resizable()
                            .frame(width: 150, height: 180)
                        VStack(alignment: .leading) {
                            Text(manga.title)
                                .font(.caption)
                                .bold()
                                .accessibilityLabel(manga.title)
                            HStack {
                                Text(manga.scoreD)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .accessibilityLabel(manga.scoreD)
                                Image(systemName: "star")
                                    .symbolVariant(.fill)
                                    .foregroundStyle(.yellow.gradient)
                                    .font(.caption)
                            }
                        }
                        .minimumScaleFactor(0.5)
                        .padding(.horizontal, 5)
                        .frame(width: 150, height: 40)
                        .blurredBackground()
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            case .failure:
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(.gray, lineWidth: 1)
                    .fill(.clear)
                    .frame(width: 150, height: 180)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    CardBestMangas2(manga: .test)
}
