//
//  BusinessNetworkProtocol.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/10/26.
//

import Foundation
import Combine

protocol BusinessNetworkProtocol {
    func fetch<T:Decodable>(_ type: T.Type, from url: URL) async throws -> T
    
    func fetch<T: Decodable>(_ type: T.Type, from url: URL) -> AnyPublisher<T, Error>
}
