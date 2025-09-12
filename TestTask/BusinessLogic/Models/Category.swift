//
//  Category.swift
//  TestTask
//
//  Created by MaxK on 11.09.2025.
//

import Foundation

struct Category: Codable, Identifiable {
    let id: Int
    let name: String
    let image: Media
}
