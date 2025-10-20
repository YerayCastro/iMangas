//
//  HeaderInformation.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import SwiftUI

struct HeaderInformation: View {
    let title: String
    var body: some View {
        HStack {
            Text(title)
                .font(.title3)
                .bold()
                .padding(.horizontal, 20)
                .accessibilityLabel(title)
            Spacer()
        }
        .padding(.top)
    }
}

#Preview {
    HeaderInformation(title: "Information")
}
