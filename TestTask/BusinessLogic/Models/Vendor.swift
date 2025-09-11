//
//  Vendor.swift
//  TestTask
//
//  Created by MaxK on 11.09.2025.
//

import Foundation

struct VendorResponse: Codable {
    let vendors: [Vendor]
}

struct Vendor: Identifiable, Codable {
    let id: Int
    let companyName: String
    let areaServed: String
    let shopType: String
    let favorited: Bool
    let follow: Bool
    let businessType: String
    let coverPhoto: Media
    let categories: [Category]
    let tags: [Tag]
    
    enum CodingKeys: String, CodingKey {
        case id
        case companyName = "company_name"
        case areaServed = "area_served"
        case shopType = "shop_type"
        case favorited, follow
        case businessType = "business_type"
        case coverPhoto = "cover_photo"
        case categories, tags
    }
}
