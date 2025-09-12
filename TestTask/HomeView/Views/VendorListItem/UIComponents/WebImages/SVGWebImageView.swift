//
//  SVGWebImageView.swift
//  TestTask
//
//  Created by MaxK on 11.09.2025.
//

import SwiftUI
import SDWebImageSwiftUI

struct SVGWebImageView: View {
    
    // MARK: - Properties
    let url: String
    let imageWidth: CGFloat
    let imageHeight: CGFloat
    
    // MARK: - Body
    var body: some View {
        WebImage(url: URL(string: url))
            .resizable()
            .scaledToFit()
            .frame(width: imageWidth, height: imageHeight)
    }
}

#Preview {
    SVGWebImageView(url: "test", imageWidth: 22, imageHeight: 22)
}
