//
//  VendorListItem.swift
//  TestTask
//
//  Created by MaxK on 11.09.2025.
//

import SwiftUI

struct VendorListItem: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VendorCardView(image: "test", areaServed: "City of London") {
                print("add to favorite")
            }
            
            VendorDetails(companyName: "North St. Butchery", categoryImageName: "icon_meat", categoryName: "Butchery", tags: "• Best meat in town • Disccounts for customers")
        }
        .padding()
    }
}

#Preview {
    VendorListItem()
}
