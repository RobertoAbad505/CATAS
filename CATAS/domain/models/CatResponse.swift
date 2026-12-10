//
//  CatResponse.swift
//  CATAS
//
//  Created by Roberto Ramirez on 11/19/26.
//

import Foundation

struct CatResponse: Decodable, Identifiable {
    let catId: String
    let tags: [String]?
    let createdAt: String?
    let url: String?
    let mimetype: String?
    
    enum CodingKeys: String, CodingKey {
        case catId = "id"
        case tags
        case createdAt = "created_at"
        case url
        case mimetype
    }
    var id = UUID()
    var identifableID: UUID {
        id
    }
    var imageURL: URL? {
        URL(string: "https://cataas.com/cat/\(catId)")
    }
}

