//
//  Favorite.swift
//  iMangas
//
//  Created by Yery Castro on 2/10/25.
//

import Foundation
import SwiftData

@Model
final class Favorite {
    @Attribute(.unique) var id: Int
    var image: URL?
    var title: String
    var score: Double
    
    init(id: Int, image: URL? = nil, title: String, score: Double) {
        self.id = id
        self.image = image
        self.title = title
        self.score = score
    }
    
}
