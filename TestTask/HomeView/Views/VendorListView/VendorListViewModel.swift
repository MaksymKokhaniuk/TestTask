//
//  VendorListViewModel.swift
//  TestTask
//
//  Created by MaxK on 12.09.2025.
//

import Foundation
import Combine

@Observable
@MainActor
class VendorListViewModel {
    
    // MARK: - State
    struct State {
        var vendors: [Vendor] = []
        var filteredVendors: [Vendor] = []
    }
    
    // MARK: - Properties
    @Published @ObservationIgnored var searchText: String = ""
    
    private(set) var state: State
    private let service: VendorServiceProtocol
    private var cancellables: Set<AnyCancellable> = []
    
    // MARK: - Init
    init(service: VendorServiceProtocol = MockVendorService()) {
        self.service = service
        self.state = State()
        fetchVendors()
        setupSearch()
    }
    
    func fetchVendors() {
        let loaded = service.fetchVendors()
        state.vendors = loaded
    }
    
    /// Create item view model for a vendor
    func getItemViewModel(for vendor: Vendor) -> VendorItemViewModel {
        VendorItemViewModel(item: vendor)
    }
    
    /// Update search text
    func onSearchTextChanged(_ text: String) {
        self.searchText = text
    }
    
    private func setupSearch() {
        $searchText
            .removeDuplicates()
            .debounce(for: .milliseconds(500), scheduler: DispatchQueue.main)
            .sink { [weak self] text in
                self?.filterVendors(by: text)
            }
            .store(in: &cancellables)
    }
    
    private func filterVendors(by text: String) {
        if text.count < 3 {
            state.filteredVendors = state.vendors
        } else {
            state.filteredVendors = state.vendors.filter {
                $0.companyName.lowercased().contains(text.lowercased())
            }
        }
    }
}
