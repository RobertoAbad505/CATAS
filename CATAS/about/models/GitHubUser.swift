//
//  GitHubUser.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/10/26.
//
import Foundation

struct GitHubUser: Codable {
    let login: String?
    let avatarUrl: String?
    let bio: String?
    let name: String?
    let location: String?
    let html_url: String?
}
