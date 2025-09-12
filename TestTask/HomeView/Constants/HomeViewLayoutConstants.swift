//
//  HomeViewLayoutConstants.swift
//  TestTask
//
//  Created by MaxK on 12.09.2025.
//

import Foundation

// MARK: - Default values
enum HomeViewLayoutConstants {
    static let defaultCornerRadius: CGFloat = 16
    static let defaultShadowRadius: CGFloat = 14
    static let defaultShadowYOffset: CGFloat = 6
    static let defaultPadding: CGFloat = 12
}

// MARK: - SearchBarView Constants
extension HomeViewLayoutConstants {
    enum SearchBarConstants {
        static let searchBarShadowOpacity: Double = 0.05
    }
}

// MARK: - VendorCardView Constants
extension HomeViewLayoutConstants {
    enum VendorCardConstants {
        static let vendorCardHeight: CGFloat = 170
        static let favoriteButtonSide: CGFloat = 36
        static let favoriteButtonPadding: CGFloat = 12
        static let placeNamePaddingHorizontal: CGFloat = 8
        static let placeNamePaddingVertical: CGFloat = 4
    }
}

// MARK: - VendorDetailsView Constants
extension HomeViewLayoutConstants {
    enum VendorDetailsConstants {
        static let vendorDetailsSpacing: CGFloat = 8
        static let categoryIconSide: CGFloat = 22
        static let categoryFontSize: CGFloat = 14
    }
}

// MARK: - VendorListItemView Constants
extension HomeViewLayoutConstants {
    enum VendorListItemConstants {
        static let vendorListItemSpacing: CGFloat = 12
        static let vendorListItemPadding: CGFloat = 16
    }
}

// MARK: - WebImageView Constants
extension HomeViewLayoutConstants {
    enum WebImageConstants {
        static let webImageCornerRadius: CGFloat = 16
        static let webImagePlaceholderOpacity: Double = 0.2
    }
}
