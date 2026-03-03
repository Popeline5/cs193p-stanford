//
//  RowView.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 09/03/2026.
//

import SwiftUI

//let row1 = ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"]


struct RowView: View {
    
    let row: [String]
    //let game: CodeBreaker
    //let selection: selection
    
    //let selection: Int

    let geometryReaderOn: Bool

    let onChoose: ((Peg) -> Void)?
    
    var body: some View {
        let keyWidth: Double = 33
        let keyRatio: Double = 3/4
        let lettersNumber: Double = 10
        let spacing: Double = 4
        let spacesNumber: Double = lettersNumber - 1
        let rowWidth: Double = (keyWidth * lettersNumber) + (spacing * spacesNumber)
        let keyHeight: Double = keyWidth / keyRatio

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
    }
}

//#Preview(traits: .swiftData) {
//    RowView(row: ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"])
//}
