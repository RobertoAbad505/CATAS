//
//  GitHubService.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/10/26.
//
import Foundation
import Combine

class GitHubService {
    
    private let network = NetworkService()
    
    func fetchUser(url: URL) async throws -> GitHubUser {
        return try await network.fetch(GitHubUser.self, from: url)
    }
    
    func fetchUserWithCombine(url: URL) -> AnyPublisher<GitHubUser, Error> {
        return network.fetch(GitHubUser.self, from: url)
    }
    func fetchWithCombine<T:Decodable>(url: URL, type: T.Type) -> AnyPublisher<T, Error> where T: Decodable {
        return URLSession.shared.dataTaskPublisher(for: url)
            .tryMap({ output in
                
                guard let response = output.response as? HTTPURLResponse else {
                    throw NetworkErrors.badResponse
                }
                guard (200...299).contains(response.statusCode) else {
                    throw NetworkErrors.httpError
                }
                
                return output.data
            })
            .decode(type: T.self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }
}
