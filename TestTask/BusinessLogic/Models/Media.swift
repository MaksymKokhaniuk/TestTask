//
//  Media.swift
//  TestTask
//
//  Created by MaxK on 11.09.2025.
//

import Foundation

struct Media: Codable {
    let id: Int
    let mediaUrl: String
    let mediaType: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case mediaUrl = "media_url"
        case mediaType = "media_type"
    }
}
