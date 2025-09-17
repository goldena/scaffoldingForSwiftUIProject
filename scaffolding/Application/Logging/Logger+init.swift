//
//  Logger.swift
//
//  Created by Denis Goloborodko on 27/02/2025.
//

import Foundation
import os

extension Logger {
    
    init(category: String) {
        self.init(
            subsystem: Bundle.main.bundleIdentifier ?? "!no-bundle-identifier!",
            category: category
        )
        
        self.debug("Logger initialized")
    }
    
}
