//
//  AlternativeTabsView.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 15/09/2025.
//

import SwiftUI

fileprivate enum AlternativeTabs: String {
    case third = "Third"
    
    var systemImage: String {
        switch self {
        case .third:
            return "trash"
        }
    }
}

struct AlternativeTabsView: View {
    
    @AppStorage("selectedAlternativeTab") fileprivate var selectedTab: AlternativeTabs = .third
        
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab(
                AlternativeTabs.third.rawValue,
                systemImage: AlternativeTabs.third.systemImage,
                value: AlternativeTabs.third
            ) {
                ThirdView()
            }
        }
    }

}

#Preview {
    AlternativeTabsView()
}
