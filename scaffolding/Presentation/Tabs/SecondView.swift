//
//  FirstView.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 15/09/2025.
//

import SwiftUI

struct SecondView: View {
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Second view")
            }
            .navigationTitle("Second")
            .navigationBarTitleDisplayMode(.inline)
            
            .toolbar {
                TabToolbar()
            }
        }
    }
    
}
