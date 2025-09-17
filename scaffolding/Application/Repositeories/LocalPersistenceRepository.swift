//
//  LocalPersistenceRepository.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 14/09/2025.
//

import Foundation

protocol LocalPersistenceRepository {
    
    func save<T: Codable>(
        _ value: T,
        forKey key: String
    )
    
    func load<T: Codable>(
        _ type: T.Type,
        forKey key: String
    ) -> T?
    
}
