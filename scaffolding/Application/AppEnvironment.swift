//
//  AppEnvironment.swift
//
//  Created by Denis Goloborodko on 15/03/2025.
//

import Foundation
import os
import SwiftData

@MainActor
final class AppEnvironment: ObservableObject, HasMainActorIsolatedLogger {
    
    lazy private(set) var log = Logger(category: String(describing: self))

    @Published private(set) var isDisplayingAlternativeTabs: Bool = false
    @Published private(set) var isDisplayingSettings: Bool = false
    
    var switchTabsAction: () -> Void {
        { [unowned self] in
            self.isDisplayingAlternativeTabs.toggle()
        }
    }
    
    var displaySettingsAction: () -> Void {
        { [unowned self] in
            self.isDisplayingSettings.toggle()
        }
    }
    
    let localPersistenceRepository: LocalPersistenceRepository
    
    let itemRepository: ItemRepository
    
    init() {
        // Compose depending on Build Config / App Flavor
        self.localPersistenceRepository = UserDefaultsLocalPersistenceRepository()
        self.itemRepository = FirstItemRepository()
    }
        
}
