//
//  MainTabsView.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 15/09/2025.
//

import SwiftUI

fileprivate enum MainTabs: String {
    case first = "First"
    case second = "Second"
    
    var systemImage: String {
        switch self {
        case .first:
            return "archivebox"
            
        case .second:
            return "checkmark.circle"
        }
    }
}

struct MainTabsView: View {
    
    @AppStorage("selectedMainTab") fileprivate var selectedTab: MainTabs = .first
        
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab(
                MainTabs.first.rawValue,
                systemImage: MainTabs.first.systemImage,
                value: MainTabs.first
            ) {
                FirstView()
            }
            
            Tab(
                MainTabs.second.rawValue,
                systemImage: MainTabs.second.systemImage,
                value: MainTabs.second
            ) {
                SecondView()
            }
        }
    }

}
