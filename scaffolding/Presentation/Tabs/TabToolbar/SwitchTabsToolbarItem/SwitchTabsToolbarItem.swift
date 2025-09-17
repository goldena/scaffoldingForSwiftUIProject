//
//  SwitchTabsToolbarItem.swift
//
//  Created by Denis Goloborodko on 24/04/2025.
//


import SwiftUI

struct SwitchTabsToolbarItem: ToolbarContent {
    
    @State var viewModel: SwitchTabsToolbarItemViewModel
    
    var body: some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            Button {
                viewModel.switchTabsAction()
            } label: {
                Image(systemName: "arrow.trianglehead.2.clockwise.rotate.90.page.on.clipboard")
            }
        }
    }
    
}
