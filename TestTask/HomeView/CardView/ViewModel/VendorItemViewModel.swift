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
    
    struct State {
        var item: Vendor
        var isFavorite: Bool
    }
    
    private(set) var state: State
    
    var item: Vendor { state.item }
    var isFavorite: Bool { state.isFavorite }
    
    init(item: Vendor) {
        self.state = State(item: item, isFavorite: item.favorited)
    }
    
    func toggleFavorite() {
        var newState = state
        newState.isFavorite.toggle()
        state = newState
    }
}
