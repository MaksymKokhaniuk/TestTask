//
//  MarketCardView.swift
//  TestTask
//
//  Created by MaxK on 10.09.2025.
//

import SwiftUI

struct VendorCardView: View {
    
    // MARK: - Properties
    let image: String
    let areaServed: String
    let isFavorite: Bool
    let onSaveButtonTap: () -> ()

    // MARK: - Body
    var body: some View {
        WebImageView(url: image, height: HomeViewLayoutConstants.VendorCardConstants.vendorCardHeight)
            .overlay(alignment: .bottom) {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.black.opacity(0.0),
                        Color.black.opacity(0.5)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .clipShape(RoundedRectangle(cornerRadius: HomeViewLayoutConstants.defaultCornerRadius))
            }
            .overlay(alignment: .topTrailing) {
                favoriteButton
                    .padding(HomeViewLayoutConstants.VendorCardConstants.favoriteButtonPadding)
            }
            .overlay(alignment: .bottomLeading) {
                placeNameBadge
                    .padding(HomeViewLayoutConstants.defaultPadding)
            }
    }
    
    // MARK: - Subviews
    private var favoriteButton: some View {
        Button {
            withAnimation(.spring) {
                onSaveButtonTap()
            }
        } label: {
            Image(isFavorite ? "save_inactive" : "save_active")
                .resizable()
                .frame(width: HomeViewLayoutConstants.VendorCardConstants.favoriteButtonSide,
                       height: HomeViewLayoutConstants.VendorCardConstants.favoriteButtonSide)
        }
    }
    
    private var placeNameBadge: some View {
        Text(areaServed)
            .font(.caption)
            .foregroundStyle(.grayPrimary)
            .padding(.vertical, HomeViewLayoutConstants.VendorCardConstants.placeNamePaddingVertical)
            .padding(.horizontal, HomeViewLayoutConstants.VendorCardConstants.placeNamePaddingHorizontal)
            .background(
                Capsule().fill(Color.white.opacity(0.9))
            )
    }
}

#Preview("is favorite") {
    VendorCardView(image: "test", areaServed: "City of London", isFavorite: true, onSaveButtonTap: { print("save button tapped") })
}

#Preview("is not favorite") {
    VendorCardView(image: "test", areaServed: "City of London", isFavorite: false, onSaveButtonTap: { print("save button tapped") })
}
