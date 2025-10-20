//
//  ExtensionsView.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import Foundation
import SwiftUI

extension View {
    func blurredBackground() -> some View {
        modifier(BlurredBackgroundModifier())
    }
    func appGradientBackground() -> some View {
        modifier(ColorBackground())
    }
}
