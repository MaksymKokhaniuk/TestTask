//
//  VendorDetails.swift
//  TestTask
//
//  Created by MaxK on 11.09.2025.
//

import SwiftUI

struct VendorDetails: View {
    let companyName: String
    let categoryImageName: String
    let categoryName: String
    let tags: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(companyName)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundStyle(.grayPrimary)
            
            HStack {
                Image(categoryImageName)
                    .resizable()
                    .frame(width: 22, height: 22)
                
                Text(categoryName)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(.graySecondary)
            }
            
            Text(tags)
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(.graySecondary)
        }
    }
}

#Preview {
    VendorDetails(companyName: "North St. Butchery", categoryImageName: "icon_meat", categoryName: "Butchery", tags: "• Best meat in town • Disccounts for customers")
}
