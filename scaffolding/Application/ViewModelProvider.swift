//
//  ViewModelProvider.swift
//
//  Created by Denis Goloborodko on 15/03/2025.
//

import Foundation

@MainActor
final class ViewModelProvider: ObservableObject {
    
    // MARK: - Application Environment
    
    private let appEnvironment: AppEnvironment
    
    // MARK: - ViewModels
    
    func tabsViewModel() -> TabsViewModel {
        .init(
            switchTabsPublisher: appEnvironment.$isDisplayingAlternativeTabs,
            showSettingsPublisher: appEnvironment.$isDisplayingSettings
        )
    }

    func settingsViewModel() -> SettingsViewModel {
        .init(localPersistenceRepository: appEnvironment.localPersistenceRepository)
    }

    func settingsMenuItemViewModel() -> SettingsMenuItemViewModel {
        .init(showSettingsAction: appEnvironment.displaySettingsAction)
    }
    
    func switchTabsToolbarItemViewModel() -> SwitchTabsToolbarItemViewModel {
        .init(switchTabsAction: appEnvironment.switchTabsAction)
    }
    
    // inject repositories/services without exposing them to the view hierarchy
    func selectedItemViewModel(selectedItem: Int) -> SelectedItemViewModel {
        .init(
            selectedItem: selectedItem,
            itemRepository: appEnvironment.itemRepository
        )
    }
    
    // MARK: - Init
    
    init(appEnvironment: AppEnvironment) {
        self.appEnvironment = appEnvironment
    }
        
}
