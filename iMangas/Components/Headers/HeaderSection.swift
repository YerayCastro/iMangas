//
//  HeaderSection.swift
//  iMangas
//
//  Created by Yery Castro on 6/10/25.
//

import SwiftUI

struct HeaderSection: View {
    let title: String
    
    var body: some View {
        HStack {
            Text(title)
                .bold()
                .font(.title2)
                .accessibilityLabel(title)
            Spacer()
        }
        .padding(.horizontal, 20)
    }
}

#Preview {
    HeaderSection(title: "Genres")
}
