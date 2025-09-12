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
        SearchBarView(searchText: Binding(
            get: { viewModel.searchText },
            set: { viewModel.onSearchTextChanged($0) })
        )
        .textFieldStyle(RoundedBorderTextFieldStyle())
        .padding()
        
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
