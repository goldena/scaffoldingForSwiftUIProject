//
//  TabsView.swift
//
//  Created by Denis Goloborodko on 16/02/2025.
//

import SwiftUI

struct TabsView: View {
    
    @EnvironmentObject var viewModelProvider: ViewModelProvider

    @State var viewModel: TabsViewModel
    
    @State private var areAlternativeTabs: Bool = false
    @State private var isPresentingSettings: Bool = false

    var body: some View {
        Group {
            if areAlternativeTabs {
                AlternativeTabsView()
            } else {
                MainTabsView()
            }
        }
        .sheet(isPresented: $isPresentingSettings) {
            SettingsView(viewModel: viewModelProvider.settingsViewModel())
        }
        
        .onChange(of: viewModel.areAlternativeTabs) {
            withAnimation {
                areAlternativeTabs.toggle()
            }
        }
        .onChange(of: viewModel.presentSettings) {
            isPresentingSettings.toggle()
        }

    }

}

//#Preview {
//    TabsView()
//}
