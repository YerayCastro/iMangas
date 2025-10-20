//
//  Card.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import SwiftUI

struct Card: View {
    let manga: Manga
    var body: some View {
        AsyncImage(url: manga.formattedMP) { phase in
            switch phase {
            case .empty:
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(.gray, lineWidth: 1)
                    .fill(.clear)
                    .frame(width: 150, height: 50)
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
                    }
                    .frame(width: 150, height: 50)
                    .blurredBackground()
                }
                .clipShape(RoundedRectangle(cornerRadius: 16))
            case .failure:
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(.gray, lineWidth: 1)
                    .fill(.clear)
                    .frame(width: 150, height: 50)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    Card(manga: .test)
}
