//
//  Mockable.swift
//
//  Created by Denis Goloborodko on 17/02/2025.
//

protocol Mockable {
    
    static var mock: Self { get }
    static var randomMock: Self? { get }
    
}

extension Mockable {

    static var randomMock: Self? { nil }
    
}
