//
//  PlaceList.swift
//  TestTask
//
//  Created by MaxK on 10.09.2025.
//

import SwiftUI

struct PlaceList: View {
    var body: some View {
        ScrollView {
            VStack(spacing: -4) {
                VendorListItem()
            }
        }
    }
}

#Preview {
    PlaceList()
}
