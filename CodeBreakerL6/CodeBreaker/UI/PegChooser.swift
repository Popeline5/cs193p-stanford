//
//  PegChooser.swift
//  CodeBreaker
//
//  Created by CS193p Instructor on 4/16/25.
//

import SwiftUI

/// A view of tappable peg
struct PegChooser: View {
    
    // MARK: Data In
    let choices: [Peg]
    
    // MARK: Data Out Function
    /// See changePegAtSelection() in CodeBreakerView
    var onChoose: ((Peg) -> Void)?
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            /// No need to add .indices since pegs are already unique
            ForEach(choices, id: \.self) { peg in
                Button {
                    onChoose?(peg)
                } label: {
                    PegView(peg: peg)
                }
            }
        }
    }
}

#Preview {
    PegChooser(choices: [Color.red, .blue, .green, .yellow].map(\.hex)) { peg in
        print("chose \(peg)")
    }
    .padding()
}
