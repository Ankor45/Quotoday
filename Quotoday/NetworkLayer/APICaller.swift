//
//  APICaller.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 31.07.2025.
//

import Foundation

final class APIQuoteCaller {
    static let shared = APIQuoteCaller()
    
    public func getQuoteList(completion: @escaping ([Quote]) -> Void) {
        let url = URL(string: "https://api.api-ninjas.com/v1/quotes")!
        var request = URLRequest(url: url)
        request.setValue("k+l2XvfXNWxG0VMElEKIlA==Q1ixZzODrS3WIeZp", forHTTPHeaderField: "X-Api-Key")

        URLSession.shared.dataTask(with: request) { data, _, error in
            guard let data = data, error == nil else { return }
            do {
                let jsonData = try JSONDecoder().decode([Quote].self, from: data)
                completion(jsonData)
                jsonData.forEach{print($0.quote)}
            }
            catch {
                print("Error: \(error)")
            }
        }.resume()
    }
}
