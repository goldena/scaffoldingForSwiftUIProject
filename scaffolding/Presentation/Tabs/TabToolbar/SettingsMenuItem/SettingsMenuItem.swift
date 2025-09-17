//
//  SettingsToolbarItem.swift
//
//  Created by Denis Goloborodko on 26/03/2025.
//

import SwiftUI

struct SettingsMenuItemView: ToolbarContent {
    
    @State var viewModel: SettingsMenuItemViewModel

    var body: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button {
                viewModel.showSettingsAction()
            } label: {
                Image(systemName: "gearshape")
            }
        }
    }
    
}
