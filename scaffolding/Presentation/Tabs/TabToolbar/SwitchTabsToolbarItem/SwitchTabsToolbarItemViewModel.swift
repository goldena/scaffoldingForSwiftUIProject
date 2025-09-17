//
//  SwitchTabsToolbarItemViewModel.swift
//
//  Created by Denis Goloborodko on 24/04/2025.
//

import Foundation

final class SwitchTabsToolbarItemViewModel: ViewModel {
    
    let switchTabsAction: () -> Void
    
    init(switchTabsAction: @escaping () -> Void) {
        self.switchTabsAction = switchTabsAction
    }
    
}
