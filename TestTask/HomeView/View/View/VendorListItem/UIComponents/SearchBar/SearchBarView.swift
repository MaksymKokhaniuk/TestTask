//
//  SearchBarView.swift
//  TestTask
//
//  Created by MaxK on 12.09.2025.
//

import SwiftUI

struct SearchBarView: View {
    @Binding var searchText: String
    var body: some View {
        HStack {
            TextField("Search...", text: $searchText)
                .textFieldStyle(.plain)
            Image("icon_search")
                .foregroundStyle(.grayPrimary)
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(
                    color: Color.black.opacity(0.05),
                    radius: 14,
                    x: 0,
                    y: 6
                )
        }
    }
}

#Preview {
    SearchBarView(searchText: .constant(""))
}
