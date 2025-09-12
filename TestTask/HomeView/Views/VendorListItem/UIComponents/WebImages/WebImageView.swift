//
//  WebImageView.swift
//  TestTask
//
//  Created by MaxK on 12.09.2025.
//

import SwiftUI

struct WebImageView: View {
    let url: String
    let height: CGFloat
    
    var body: some View {
        AsyncImage(url: URL(string: url)) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(height: height)
                    .frame(maxWidth: .infinity)
                    .background(Color.gray.opacity(HomeViewLayoutConstants.WebImageConstants.webImagePlaceholderOpacity))
                    .clipShape(RoundedRectangle(cornerRadius: HomeViewLayoutConstants.defaultCornerRadius))
            case .success(let loadedImage):
                loadedImage
                    .resizable()
                    .scaledToFill()
                    .frame(height: height)
                    .clipShape(RoundedRectangle(cornerRadius: HomeViewLayoutConstants.defaultCornerRadius))
            case .failure(_):
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: height)
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.gray)
                    .clipShape(RoundedRectangle(cornerRadius: HomeViewLayoutConstants.defaultCornerRadius))
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    WebImageView(url: "test", height: 120)
}
