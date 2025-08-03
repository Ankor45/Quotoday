//
//  QuoteModel.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 31.07.2025.
//

import Foundation

struct Quote: Codable {
    let quote: String
    let author: String
    let category: String
}

extension Quote {
    static func getQuotesList() -> [Quote] {
        return [
            Quote(quote: "Работа не волк. Никто не волк. Только волк — волк", author: "Джейсон Стетхем", category: "Цитаты Стетхема Том 1"),
            Quote(quote: "Настоящий мужчина, как ковер тети Зины — с каждым годом лысеет.", author: "Джейсон Стетхем", category: "Цитаты Стетхема Том 1"),
            Quote(quote: "Мама учила не ругаться матом, но жизнь научила не ругаться матом при маме.", author: "Джейсон Стетхем", category: "Цитаты Стетхема Том 2"),
            Quote(quote: "Если закрыть глаза, становится темно.", author: "Джейсон Стетхем", category: "Цитаты Стетхема Том 2"),
            Quote(quote: "Упал – вставай, встал - упадай", author: "Джейсон Стетхем", category: "Цитаты Стетхема Том 3"),
            Quote(quote: "Если тебе где-то не рады в рваных носках, то и в целых туда идти не стоит.", author: "Джейсон Стетхем", category: "Цитаты Стетхема Том 3"),
            Quote(quote: "«Жи-ши» пиши от души.", author: "Джейсон Стетхем", category: "Цитаты Стетхема Том 4"),
            Quote(quote: "В Риме был, а папы не видал.", author: "Джейсон Стетхем", category: "Цитаты Стетхема Том 4"),
            Quote(quote: "Тут — это вам не там.", author: "Джейсон Стетхем", category: "Цитаты Стетхема Том 5"),
            Quote(quote: "Кто рано встает — тому весь день спать хочется.", author: "Джейсон Стетхем", category: "Цитаты Стетхема Том 5"),
        ]
    }
}
