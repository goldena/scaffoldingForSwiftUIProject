//
//  scaffoldingApp.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 14/09/2025.
//

import SwiftUI

@main
struct scaffoldingApp: App {
    
    private let appEnvironment: AppEnvironment
    private let viewModelProvider: ViewModelProvider

    var body: some Scene {
        WindowGroup {
            TabsView(viewModel: viewModelProvider.tabsViewModel())
        }
        .environmentObject(viewModelProvider)
    }
    
    init() {
        // Compose environment depending on the Build Config / App FlavorViewModel
        self.appEnvironment = AppEnvironment()
        self.viewModelProvider = ViewModelProvider(appEnvironment: appEnvironment)
    }
    
}
