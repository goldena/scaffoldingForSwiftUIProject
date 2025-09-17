//
//  SelectedItemViewModel.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 17/09/2025.
//

import Foundation

final class SelectedItemViewModel: ViewModel {
    
    private let itemRepository: ItemRepository
    
    private(set) var selectedItem: Int
    
    init(
        selectedItem: Int,
        itemRepository: ItemRepository
    ) {
        self.selectedItem = selectedItem
        self.itemRepository = itemRepository
    }
    
}
