//
//  FirstView.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 15/09/2025.
//

import SwiftUI

struct FirstView: View {
    
    @EnvironmentObject var viewModelProvider: ViewModelProvider
    
    @State private var selectedItem: Int?
    
    var body: some View {
        NavigationStack {
            ScrollView {
                ForEach(
                    0..<100,
                    id: \.self
                ) { item in
                    HStack {
                        Text("Item: \(item)")
                            .font(.headline)

                        Spacer()
                    }
                    .padding()
                    
                    .onTapGesture {
                        self.selectedItem = item
                    }
                }
            }
            .navigationTitle("First")
            .navigationBarTitleDisplayMode(.inline)
            
            .toolbar {
                TabToolbar()
            }
            
            .sheet(item: $selectedItem) { item in
                SelectedItemView(selectedItemViewModel: viewModelProvider.selectedItemViewModel(selectedItem: item))
            }
        }
    }
    
}
