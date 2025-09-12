//
//  VendorListItemView.swift
//  TestTask
//
//  Created by MaxK on 11.09.2025.
//

import SwiftUI

struct VendorListItemView: View {
    
    // MARK: - Properties
    @State var viewModel: VendorItemViewModel
    
    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: HomeViewLayoutConstants.VendorListItemConstants.vendorListItemSpacing) {
            // Vendor image card with favorite button
            VendorCardView(
                image: viewModel.state.item.coverPhoto.mediaUrl,
                areaServed: viewModel.state.item.areaServed,
                isFavorite: viewModel.state.isFavorite
            ) {
                viewModel.toggleFavorite()
                print("Favorite toggled: \(viewModel.state.isFavorite)")
            }
            
            // Vendor details: name, categories, tags
            VendorDetailsView(vendor: viewModel.state.item)
        }
        .padding()
    }
}

#Preview {
    VendorListItemView(
        viewModel: VendorItemViewModel(
            item: Vendor(
                id: 99,
                companyName: "Florists + Fashion",
                areaServed: "Newry",
                shopType: "Bike Shop",
                favorited: false,
                follow: false,
                businessType: "virtual",
                coverPhoto: Media(
                    id: 984,
                    mediaUrl: "https://cdn-staging.chatsumer.app/eyJidWNrZXQiOiJjaGF0c3VtZXItZ2VuZXJhbC1zdGFnaW5nLXN0b3JhZ2UiLCJrZXkiOiIxMy84ZjMzZTgyNy0yNzIxLTQ3ZjctYjViNS0zM2Q5Y2E2MTM1OGQuanBlZyJ9",
                    mediaType: "image"
                ),
                categories: [
                    Category(id: 40, name: "Florists", image: Media(id: 1348, mediaUrl: "https://media-staging.chatsumer.app/48/1830f855-6315-4d3c-a5dc-088ea826aef2.svg", mediaType: "image")),
                    Category(id: 41, name: "Fashion Accessories", image: Media(id: 1366, mediaUrl: "https://media-staging.chatsumer.app/48/1830f855-6315-4d3c-a5dc-088ea826aef2.svg", mediaType: "image"))
                ],
                tags: [
                    Tag(id: 99, name: "BMX", purpose: "shop"),
                    Tag(id: 100, name: "Giant", purpose: "shop"),
                    Tag(id: 101, name: "Cycle", purpose: "shop")
                ]
            )
        )
    )
}
