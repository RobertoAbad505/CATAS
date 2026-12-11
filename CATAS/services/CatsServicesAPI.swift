//
//  CatsServicesAPI.swift
//  CATAS
//
//  Created by Roberto Ramirez on 11/19/26.
//

import Combine
import Foundation

class CatsServicesAPI {
    
    private var api: MyNetworkProtocol = {
//        if #DEBUG {
//            return NetworkService()
//        } else {
//            return MockNetworkService()
//        }
        return NetworkService()
    }()
    
    func fetchAsync(url: URL) async throws -> [CatResponse] {
        return try await api.fetch([CatResponse].self, from: url)
    }
    
    func fetchWithCombine(url: URL) -> AnyPublisher<[CatResponse], Error> {
        return api.fetch([CatResponse].self, from: url)
    }
}

