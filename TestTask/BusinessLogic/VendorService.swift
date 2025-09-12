//
//  VendorService.swift
//  TestTask
//
//  Created by MaxK on 11.09.2025.
//

import Foundation

protocol VendorServiceProtocol {
    func fetchVendors() -> [Vendor]
}

// Mock implementation for local JSON file
final class MockVendorService: VendorServiceProtocol {
    func fetchVendors() -> [Vendor] {
        guard let url = Bundle.main.url(forResource: "vendors", withExtension: "json") else {
            print("file not found")
            return []
        }
        
        do {
            // Decode JSON into VendorResponse model
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let response = try decoder.decode(VendorResponse.self, from: data)
            return response.vendors
        }
        catch {
            print("failed to parse file \(error.localizedDescription)")
            return []
        }
    }
}
