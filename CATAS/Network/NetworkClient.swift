//
//  NetworkClient.swift
//  CATAS
//
//  Created by Roberto Ramirez on 11/19/26.
//

import Foundation
import Combine

final class NetworkClient: APIClient {
    
    func fetch<T>(_ type: T.Type, from url: URL) async throws -> T where T : Decodable {
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkErrors.badResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkErrors.httpError
        }
        print(String(data: data, encoding: .utf8) ?? "Invalid JSON")
        return try JSONDecoder().decode(T.self, from: data)
    }
    
    
}

final class NetworkCombineClient: CombineClient {
    func request<T>(_ type: T.Type, from url: URL) -> AnyPublisher<T, Error> where T : Decodable {
        URLSession.shared.dataTaskPublisher(for: url)
            .tryMap { output in
                
                guard let response = output.response as? HTTPURLResponse else {
                    throw NetworkErrors.badResponse
                }
                
                guard (200...299).contains(response.statusCode) else {
                    throw NetworkErrors.httpError
                }
                print(String(data: output.data, encoding: .utf8) ?? "Invalid JSON")
                return output.data
            }
            .decode(type: T.self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }
    
    
}

enum NetworkErrors: Error {
    case urlError
    case badResponse
    case httpError
}

protocol APIClient {
    func fetch<T:Decodable>(_ type: T.Type, from url: URL) async throws -> T
}

protocol CombineClient {
    func request<T: Decodable>(_ type: T.Type, from url: URL) -> AnyPublisher<T, Error>
}
