//
//  ColorBackground.swift
//  iMangas
//
//  Created by Yery Castro on 11/10/25.
//

import SwiftUI

struct ColorBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                LinearGradient(
                    colors: [
                        Color.purple.opacity(0.3),
                        Color.pink.opacity(0.2),
                        Color.orange.opacity(0.1)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            
    }
}
