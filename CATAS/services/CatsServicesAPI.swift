//
//  CatsServicesAPI.swift
//  CATAS
//
//  Created by Roberto Ramirez on 11/19/26.
//

import Combine
import Foundation

class CatsServicesAPI: CatService {
    
    private let urlString: String = "https://cataas.com/api/cats?limit=10&skip="
    
    private let api: NetworkClient = .init()
    
    private let combineApi: NetworkCombineClient = .init()
    
    func fetchCats(skip: Int = 0) async throws -> [CatResponse] {
        
        guard let url = URL(string: "\(urlString)\(skip)") else {
            throw NetworkErrors.urlError
        }
        
        return try await api.fetch([CatResponse].self, from: url)
    }
    
    func fetchCatsWithCombine(skip: Int = 0) -> AnyPublisher<[CatResponse], Error> {
        let url = URL(string: "\(urlString)\(skip)")!
        
        return combineApi.request([CatResponse].self, from: url)
    }
    
    
}


protocol CatService {
    
    func fetchCats(skip: Int) async throws ->  [CatResponse]
    
    func fetchCatsWithCombine(skip: Int) -> AnyPublisher<[CatResponse], Error>
}

