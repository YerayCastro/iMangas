//
//  Author.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import Foundation

struct Author: Codable, Hashable, Identifiable {
    var firstName: String
    var lastName: String
    let id: String
    var role: Role
}
