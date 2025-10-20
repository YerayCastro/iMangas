//
//  MangaSectionCard.swift
//  iMangas
//
//  Created by Yery Castro on 6/10/25.
//

import SwiftUI

struct MangaSectionCard: View {
    let color: Color
    let title: String
    let icon: String
    var body: some View {
        RoundedRectangle(cornerRadius: 16)
            .frame(width: 180, height: 100)
            .foregroundStyle(color.gradient.opacity(0.6))
            .overlay {
                HStack {
                    VStack {
                        Spacer()
                        Text(title)
                            .foregroundStyle(.white)
                            .accessibilityLabel(title)
                    }
                    Spacer()
                    VStack {
                        Text(icon)
                            .font(.largeTitle)
                        Spacer()
                    }
                }
                .padding()
            }
    }
}

#Preview {
    MangaSectionCard(color: .blue, title: "Action", icon: "👦")
}
