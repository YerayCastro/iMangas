//
//  EnumTabSelected.swift
//  iMangas
//
//  Created by Yery Castro on 12/10/25.
//

import Foundation

enum EnumTabSelected: Identifiable {
    var id: Self { self }
    
    case mangas
    case favorites
    case search
}
