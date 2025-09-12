//
//  VendorListViewModel.swift
//  TestTask
//
//  Created by MaxK on 12.09.2025.
//

import Foundation

@Observable
@MainActor
class VendorListViewModel {
    
    struct State {
        var vendors: [Vendor] = []
    }
    
    private(set) var state: State
    private let service: VendorServiceProtocol
    
    init(service: VendorServiceProtocol = MockVendorService()) {
        self.service = service
        self.state = State()
        fetchVendors()
    }
    
    func fetchVendors() {
        let loaded = service.fetchVendors()
        state.vendors = loaded
    }
    
    func getItemViewModel(for vendor: Vendor) -> VendorItemViewModel {
        VendorItemViewModel(item: vendor)
    }
    
}
