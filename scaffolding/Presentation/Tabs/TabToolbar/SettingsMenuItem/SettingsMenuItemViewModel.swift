//
//  SettingsMenuItemViewModel.swift
//
//  Created by Denis Goloborodko on 26/04/2025.
//


import Foundation

final class SettingsMenuItemViewModel: ViewModel {
    
    let showSettingsAction: () -> Void
    
    init(showSettingsAction: @escaping () -> Void) {
        self.showSettingsAction = showSettingsAction
    }
    
}
