//
//  VendorListView.swift
//  TestTask
//
//  Created by MaxK on 12.09.2025.
//

import SwiftUI

struct VendorListView: View {
    
    // MARK: - Properties
    @State var viewModel: VendorListViewModel
    
    // MARK: - Body
    var body: some View {
        // Search bar for filtering vendors
        SearchBarView(searchText: Binding(
            get: { viewModel.searchText },
            set: { viewModel.onSearchTextChanged($0) })
        )
        .textFieldStyle(RoundedBorderTextFieldStyle())
        .padding()
        
        // Vendor list
        ScrollView {
            ForEach(viewModel.state.filteredVendors) { vendor in
                VendorListItemView(viewModel: viewModel.getItemViewModel(for: vendor))
            }
        }
        .scrollIndicators(.hidden)
    }
}

#Preview {
    VendorListView(viewModel: VendorListViewModel(service: MockVendorService()))
}
