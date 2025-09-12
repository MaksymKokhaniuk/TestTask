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
            RoundedRectangle(cornerRadius: HomeViewLayoutConstants.defaultCornerRadius)
                .fill(Color.white)
                .shadow(
                    color: Color.black.opacity(HomeViewLayoutConstants.SearchBarConstants.searchBarShadowOpacity),
                    radius: HomeViewLayoutConstants.defaultShadowRadius,
                    x: 0,
                    y: HomeViewLayoutConstants.defaultShadowYOffset
                )
        }
    }
}

#Preview {
    SearchBarView(searchText: .constant(""))
}
