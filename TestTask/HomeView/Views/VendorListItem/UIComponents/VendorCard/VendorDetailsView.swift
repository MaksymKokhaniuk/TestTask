//
//  VendorDetailsView.swift
//  TestTask
//
//  Created by MaxK on 11.09.2025.
//

import SwiftUI

struct VendorDetailsView: View {
    
    // MARK: - Properties
    let vendor: Vendor
    
    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: HomeViewLayoutConstants.VendorDetailsConstants.vendorDetailsSpacing) {
            
            // Vendor company name
            Text(vendor.companyName)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundStyle(.grayPrimary)
            
            // Vendor categories with icons
            HStack {
                ForEach(vendor.categories) { category in
                    HStack {
                        SVGWebImageView(url: category.image.mediaUrl,
                                        imageWidth: HomeViewLayoutConstants.VendorDetailsConstants.categoryIconSide,
                                        imageHeight: HomeViewLayoutConstants.VendorDetailsConstants.categoryIconSide)
                        
                        Text(category.name)
                            .font(.system(size: HomeViewLayoutConstants.VendorDetailsConstants.categoryFontSize,
                                          weight: .regular))
                            .foregroundStyle(.grayPrimary)
                    }
                }
            }
            
            // Vendor tags
            if !vendor.tags.isEmpty {
                Text(vendor.tags.map { "• \($0.name)" }.joined(separator: " "))
                    .font(.system(size: HomeViewLayoutConstants.VendorDetailsConstants.categoryFontSize,
                                  weight: .regular))
                    .foregroundStyle(.graySecondary)
            }
        }
    }
}

#Preview {
    VendorDetailsView(
        vendor: Vendor(
            id: 99,
            companyName: "Florists + Fashion",
            areaServed: "Newry",
            shopType: "Bike Shop",
            favorited: false,
            follow: false,
            businessType: "virtual",
            coverPhoto: Media(
                id: 984,
                mediaUrl: "https://cdn-staging.chatsumer.app/sample.jpg",
                mediaType: "image"
            ),
            categories: [
                Category(id: 40, name: "Florists",
                         image: Media(id: 1348,
                                      mediaUrl: "https://media-staging.chatsumer.app/sample.svg",
                                      mediaType: "image")),
                Category(id: 41, name: "Fashion Accessories",
                         image: Media(id: 1366,
                                      mediaUrl: "https://media-staging.chatsumer.app/sample.svg",
                                      mediaType: "image"))
            ],
            tags: [
                Tag(id: 99, name: "BMX", purpose: "shop"),
                Tag(id: 100, name: "Giant", purpose: "shop")
            ]
        )
    )
}
