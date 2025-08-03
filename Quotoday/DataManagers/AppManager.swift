//
//  CategoriesManager.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 03.08.2025.
//

import UIKit

final class AppManager {
    static let shared = AppManager()
    
    var categories = Category.getCategories()
    var quotes = [Quote]()
    var saveQuptes = [Quote]()
    var selectedCategory = Set<String>()
    
    func filterQuotesByCategory() {
        var quotesByCategory = [Quote]()
        let quotesBeforeFilter = quotes
        saveQuptes = quotesBeforeFilter.count > saveQuptes.count ? quotesBeforeFilter : saveQuptes
        var categoriesSelected = Set<String>()
        for category in categories {
            if category.isSelected, categoriesSelected.count < 3 {
                categoriesSelected.insert(category.type)
            }
            let filteredQuotes = quotes.filter { $0.category == category.type }
            quotesByCategory.append(contentsOf: filteredQuotes)
        }
        if !selectedCategory.isEmpty {
            selectedCategory = []
            quotes = saveQuptes
        } else {
            quotes = quotesByCategory
            selectedCategory = categoriesSelected
        }
    }
}
