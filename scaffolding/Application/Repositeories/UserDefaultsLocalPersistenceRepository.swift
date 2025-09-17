//
//  UserDefaultsLocalPersistenceRepository.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 14/09/2025.
//

import Foundation

final class UserDefaultsLocalPersistenceRepository: LocalPersistenceRepository {

    private let userDefaults: UserDefaults
    
    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func save<T>(
        _ value: T,
        forKey key: String
    ) where T: Codable {
        if let data = try? JSONEncoder().encode(value) {
            userDefaults.set(data, forKey: key)
        }
    }
    
    func load<T>(
        _ type: T.Type,
        forKey key: String
    ) -> T? where T: Codable {
        if let data = userDefaults.data(forKey: key) {
            return try? JSONDecoder().decode(T.self, from: data)
        }
        return nil
    }
        
}
