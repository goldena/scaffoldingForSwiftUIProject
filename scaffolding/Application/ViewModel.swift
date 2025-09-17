//
//  ViewModel.swift
//
//  Created by Denis Goloborodko on 02/03/2025.
//

import Foundation
import Combine
import os

@MainActor
class ViewModel: HasMainActorIsolatedLogger {
        
    lazy private(set) var log = Logger(category: String(describing: self))

    private var cancellables: Set<AnyCancellable> = []
    
    func subscribe<T>(
        to publisher: Published<T>.Publisher,
        _ action: @escaping (T) -> Void
    ) {
        publisher
            .sink { error in
                self.log.debug("Received completion from with \(String(describing: error))")
            } receiveValue: { [weak self] value in
                guard let self else {
                    return
                }
                
                log.debug("Received new value \(String(describing: value))")
                
                action(value)
            }
            .store(in: &cancellables)
    }
    
}
    
//    #if DEBUG
//        deinit {
//            log.debug("\(String(describing: self)) deinitialized")
//        }
//    #endif
