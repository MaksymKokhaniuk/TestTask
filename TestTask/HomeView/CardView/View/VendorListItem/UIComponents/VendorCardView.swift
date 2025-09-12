//
//  MarketCardView.swift
//  TestTask
//
//  Created by MaxK on 10.09.2025.
//

import SwiftUI

struct VendorCardView: View {
    let image: String
    let areaServed: String
    let isFavorite: Bool
    let onSaveButtonTap: () -> ()

    var body: some View {
        WebImageView(url: image, height: 170)
            .overlay(alignment: .bottom) {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.black.opacity(0.0),
                        Color.black.opacity(0.5)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .overlay(alignment: .topTrailing) {
                favoriteButton
                    .padding(12)
            }
            .overlay(alignment: .bottomLeading) {
                placeNameBadge
                    .padding(8)
            }
    }
    
    private var favoriteButton: some View {
        Button {
            withAnimation(.spring) {
                onSaveButtonTap()
            }
        } label: {
            Image(isFavorite ? "save_inactive" : "save_active")
                .resizable()
                .frame(width: 36, height: 36)
        }
    }
    
    private var placeNameBadge: some View {
        Text(areaServed)
            .font(.caption)
            .foregroundStyle(.grayPrimary)
            .padding(.vertical, 4)
            .padding(.horizontal, 8)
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
