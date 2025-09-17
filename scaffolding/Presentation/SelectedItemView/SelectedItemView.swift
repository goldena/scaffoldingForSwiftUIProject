//
//  SwiftUIView.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 17/09/2025.
//

import SwiftUI

struct SelectedItemView: View {
    
    @State var selectedItemViewModel: SelectedItemViewModel
    
    var body: some View {
        Text("Selected item: \(selectedItemViewModel.selectedItem)")
    }
    
}
