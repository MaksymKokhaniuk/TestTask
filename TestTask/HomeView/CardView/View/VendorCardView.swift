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
    let onSaveButtonTap: () -> ()

    var body: some View {
        
        Image(image)
            .resizable()
            .scaledToFill()
            .frame(height: 170)
            .clipShape(RoundedRectangle(cornerRadius: 16))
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
                saveButton
                    .padding(12)
            }
            .overlay(alignment: .bottomLeading) {
                placeNameBadge
                    .padding(8)
            }
    }
    
    private var saveButton: some View {
        Button {
            withAnimation(.spring) {
                onSaveButtonTap()
            }
        } label: {
            Image("save_inactive")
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

#Preview {
    VendorCardView(image: "test", areaServed: "City of London", onSaveButtonTap: { print("save button tapped") })
}
