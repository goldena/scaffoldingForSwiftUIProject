//
//  TabsViewModel.swift
//
//  Created by Denis Goloborodko on 15/04/2025.
//

import Foundation
import Combine

@Observable
class TabsViewModel: ViewModel {
    
    private(set) var areAlternativeTabs: Bool = false
    private(set) var presentSettings: Bool = false
 
    init(
        switchTabsPublisher: Published<Bool>.Publisher,
        showSettingsPublisher: Published<Bool>.Publisher
    ) {
        super.init()
        
        self.subscribe(to: switchTabsPublisher) { [weak self] value in
            self?.areAlternativeTabs = value
        }
        self.subscribe(to: showSettingsPublisher) { [weak self] value in
            self?.presentSettings = value
        }
    }
    
}
