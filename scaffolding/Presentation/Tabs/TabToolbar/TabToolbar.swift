//
//  TodoListToolbar.swift
//
//  Created by Denis Goloborodko on 23/04/2025.
//

import SwiftUI

struct TabToolbar: ToolbarContent {

    @EnvironmentObject var viewModelProvider: ViewModelProvider
    
    var body: some ToolbarContent {
        SwitchTabsToolbarItem(viewModel: viewModelProvider.switchTabsToolbarItemViewModel())
        SettingsMenuItemView(viewModel: viewModelProvider.settingsMenuItemViewModel())
    }
    
}
