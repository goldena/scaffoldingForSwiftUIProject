//
//  SettingsViewModel.swift
//
//  Created by Denis Goloborodko on 20/03/2025.
//

import SwiftData

final class SettingsViewModel: ViewModel {
        
    private let localPersistenceRepository: LocalPersistenceRepository
    
    init(localPersistenceRepository: LocalPersistenceRepository) {
        self.localPersistenceRepository = localPersistenceRepository
    }

}
