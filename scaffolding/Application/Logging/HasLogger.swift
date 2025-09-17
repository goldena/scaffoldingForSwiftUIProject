//
//  HasLogger.swift
//
//  Created by Denis Goloborodko on 02/03/2025.
//

import Foundation
import os

protocol HasActorIsolatedLogger: Actor {
    var log: Logger { get }
}

@MainActor
protocol HasMainActorIsolatedLogger: AnyObject {
    var log: Logger { get }
}

protocol HasLogger: AnyObject {
    var log: Logger { get }
}

// Default init:
// lazy private(set) var log = Logger(category: String(describing: self))

