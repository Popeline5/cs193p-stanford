//
//  PegChooser.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 12/02/2026.
//

//Equivalent of keyboard letters

import SwiftUI

// A view of tappable `peg choices` either emojis or color.
struct PegChooser: View {
    
    // MARK: Data In
    let choices: [Peg]
    let game: CodeBreaker
    
    /// Choose a peg ???
    // MARK: Data Out Function
    let onChoose: ((Peg) -> Void)?
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            /// No need to add .indices since pegs are already unique
            ForEach(choices, id: \.self) { peg in
                Button {
                    onChoose?(peg)
                } label: {
                    PegView(peg: peg, pegType: game.pegType)
                }
            }
        }
    }
}

//#Preview {
//    PegChooser()
//}
