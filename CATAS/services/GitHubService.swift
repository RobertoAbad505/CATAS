//
//  GitHubService.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/10/26.
//

import Foundation

class GitHubService {
    
    private let network = NetworkService()
    
    private let url: String = "https://api.github.com/users/RobertoAbad505"
    
    func fetchUser() async throws -> GitHubUser {
        
        guard let url = URL(string: url) else {
            throw NetworkErrors.urlError
        }
        
        return try await network.fetch(GitHubUser.self, from: url)
    }
    
}
