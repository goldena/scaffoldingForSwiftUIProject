//
//  FirstView.swift
//  scaffolding
//
//  Created by Denis Goloborodko on 15/09/2025.
//

import SwiftUI

struct ThirdView: View {
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Third view")
            }
            .navigationTitle("Third")
            .navigationBarTitleDisplayMode(.inline)
            
            .toolbar {
                TabToolbar()
            }
        }
    }
    
}
