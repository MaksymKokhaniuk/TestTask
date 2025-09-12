//
//  VendorListView.swift
//  TestTask
//
//  Created by MaxK on 12.09.2025.
//

import SwiftUI

struct VendorListView: View {
    @State var viewModel: VendorListViewModel
    
    var body: some View {
        ScrollView {
            ForEach(viewModel.state.vendors) { vendor in
                VendorListItemView(viewModel: viewModel.getItemViewModel(for: vendor))
            }
        }
        .scrollIndicators(.hidden)
    }
}

#Preview {
    VendorListView(viewModel: VendorListViewModel(service: MockVendorService()))
}
