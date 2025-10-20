//
//  DateFormated.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import Foundation

extension DateFormatter {
    static let dateFormat = {
            let date = DateFormatter()
            date.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
            return date
        }()
}
