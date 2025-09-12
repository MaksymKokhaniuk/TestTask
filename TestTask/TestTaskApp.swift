//
//  TestTaskApp.swift
//  TestTask
//
//  Created by MaxK on 10.09.2025.
//

import SwiftUI
import SDWebImageSVGCoder

@main
struct TestTaskApp: App {
    @State var vendorListViewModel = VendorListViewModel()
    
    init() {
        let SVGCoder = SDImageSVGCoder.shared
        SDImageCodersManager.shared.addCoder(SVGCoder)
    }
    
    var body: some Scene {
        WindowGroup {
            VendorListView(viewModel: vendorListViewModel)
        }
    }
}
