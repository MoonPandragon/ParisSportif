//
//  HTTPClient.swift
//  Data
//
//  Created by Julien Pretet on 28/08/2025.
//

import Foundation

protocol HttpClient {
    func fetch<T: Decodable>(_ endpoint: APIEndpoint) async throws -> T
}

struct HttpClientImplementation: HttpClient {
    func fetch<T: Decodable>(_ endpoint: APIEndpoint) async throws -> T {
        let (data, response) = try await URLSession.shared.data(from: endpoint.url)

        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    }
}
