//
//  NavigationHeader.swift
//  iMangas
//
//  Created by Yery Castro on 11/10/25.
//

import SwiftUI

struct NavigationHeader: View {
    let title: String
    let icon: String
    var body: some View {
        HStack {
            Text(title)
                .accessibilityLabel(title)
            Image(systemName: icon)
            Spacer()
        }
        .padding(.horizontal, 20)
        .bold()
        .font(.headline)
    }
}

#Preview {
    NavigationHeader(title: "Best mangas", icon: "chevron.forward")
}
