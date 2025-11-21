//
//  Untitled.swift
//  swiftui_test
//
//  Created by Classplus on 21/11/25.
//

import Foundation

enum APIService {
    private static let urlString = "https://mocki.io/v1/a4ed58f5-79a0-4253-8675-4624ce5ba30d"
    
    static func fetchSongs() async throws -> [Song] {
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode([Song].self, from: data)
    }
}
