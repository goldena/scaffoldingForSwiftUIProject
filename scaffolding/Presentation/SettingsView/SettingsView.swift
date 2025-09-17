//
//  SettingsView.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 15/09/2025.
//

import SwiftUI

struct SettingsView: View {
    
    @State var viewModel: SettingsViewModel
    
    var body: some View {
        Text("Settings")
    }
}

#Preview {
    SettingsView(viewModel: SettingsViewModel(localPersistenceRepository: UserDefaultsLocalPersistenceRepository()))
}
