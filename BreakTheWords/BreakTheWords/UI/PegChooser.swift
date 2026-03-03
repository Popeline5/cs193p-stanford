//
//  PegChooser.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 22/02/2026.
//

import SwiftUI

// A view of tappable `peg choices` either emojis or color.
struct PegChooser: View {
    

    // MARK: Data In
    let game: CodeBreaker
    let geometryReaderOn: Bool
    let rows = [["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"],
                [ "A", "S", "D", "F", "G", "H", "J", "K", "L"],
                ["Z", "X","C", "V", "B", "N", "M", ""]]
    
    // MARK: Data Out Function
    let onChoose: ((Peg) -> Void)?
    
    //@State private var frameLength: CGFloat = 10
    
    //@Binding var selection: Int
    
    @State private var lettersNumber: Int = 0
    
    // MARK: - Body
    
    var body: some View {
        
        let keyWidth: Double = 33
        let keyRatio: Double = 3/4
        let lettersNumber: Double = 10
        let spacing: Double = 4
        let spacesNumber: Double = lettersNumber - 1
        let rowWidth: Double = (keyWidth * lettersNumber) + (spacing * spacesNumber)
        let keyHeight: Double = keyWidth / keyRatio
        
        VStack(spacing: 4) {
            /// No need to add .indices since pegs are already unique
            ForEach(rows, id: \.self) { row in
                HStack(spacing: spacing) {
                    ForEach(row, id: \.self) { letter in
                        Button {
                            onChoose?(letter)
                        } label: {
                            PegView(peg: letter, geometryReaderOn: geometryReaderOn)
                                .frame(width: keyWidth, height: keyHeight)

                        }
                     }

                }
                .frame(maxWidth: rowWidth)
                
//                lettersNumber = row.count
                
//                RowView(row: row/*, game: game*//*, selection: selection*/) { peg in
//                    /// The tapped peg is sent to `setGuessPeg` to add it to `guess
//                    game.setGuessPeg(peg, at: selection)
//                    /// selection is wraps back to 0 thanks to modulo
//                    selection = (selection + 1) % game.masterCode.pegs.count
//                }
                
//                HStack(spacing: gap) {
//                    ForEach(row, id: \.self) { letter in
//                        Button {
//                            onChoose?(letter)
//                        } label: {
//                            PegView(peg: letter)
//                                .frame(maxWidth: pegWidth)
//
//                        }
//                    }
//                }
            }
        }
        //.padding()

    }
}
