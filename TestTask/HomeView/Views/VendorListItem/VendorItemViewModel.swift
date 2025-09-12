//
//  VendorItemViewModel.swift
//  TestTask
//
//  Created by MaxK on 11.09.2025.
//

import Foundation

@Observable
@MainActor
class VendorItemViewModel {
    
    // MARK: - State
    struct State {
        var item: Vendor
        var isFavorite: Bool
    }
    
    private(set) var state: State
    
    // MARK: - Init
    init(item: Vendor) {
        self.state = State(item: item, isFavorite: item.favorited)
    }
    
    /// Toggle favorite status of the vendor
    func toggleFavorite() {
        var newState = state
        newState.isFavorite.toggle()
        state = newState
    }
}
