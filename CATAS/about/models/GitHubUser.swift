//
//  GitHubUser.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/10/26.
//
import Foundation

struct GitHubUser: Decodable {
    let login: String?
    let avatarUrl: String?
    let bio: String?
    let name: String?
    let location: String?
    
    enum CodingKeys: String, CodingKey {
        case login
        case avatarUrl = "avatar_url"
        case bio
        case name
        case location
    }
}
