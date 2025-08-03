//
//  CategoryModel.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 03.08.2025.
//

import Foundation

struct Category {
    let type: String
    var isSelected: Bool = false
}

extension Category {
    static func getCategories() -> [Category] {
     return [
        Category(type: "Family"),
        Category(type: "Friends"),
        Category(type: "Work"),
        Category(type: "Health"),
        Category(type: "Love"),
        Category(type: "Other"),
     ]
    }
}
