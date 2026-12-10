//
//  CatsServicesAPI.swift
//  CATAS
//
//  Created by Roberto Ramirez on 11/19/26.
//

import Combine
import Foundation

class CatsServicesAPI {
    
    private let urlString: String = "https://cataas.com/api/cats?limit=10&skip="
    
    private var api: MyNetworkProtocol = {
//        if #DEBUG {
//            return NetworkService()
//        } else {
//            return MockNetworkService()
//        }
        return NetworkService()
    }()
    
    func fetchAsync(skip: Int = 0) async throws -> [CatResponse] {
        guard let url = URL(string: "\(urlString)\(skip)") else {
            throw NetworkErrors.urlError
        }
        return try await api.fetch([CatResponse].self, from: url)
    }
    
    func fetchWithCombine(skip: Int = 0) -> AnyPublisher<[CatResponse], Error> {
        let url = URL(string: "\(urlString)\(skip)")!
        return api.fetch([CatResponse].self, from: url)
    }
}

