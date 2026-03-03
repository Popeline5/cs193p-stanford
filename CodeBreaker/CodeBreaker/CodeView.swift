//
//  CodeView.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 12/02/2026.
//

import SwiftUI

/// A view of code view
struct CodeView: View {
    //MARK: Data In
    let code: Code
    let game: CodeBreaker

    // MARK: Data Owned by the View
    @Binding var selection: Int
    
    //MARK: - Body
    
    var body: some View {
        ForEach(code.pegs.indices, id: \.self) { index in
            PegView(peg: code.pegs[index], pegType: game.pegType)
                .padding(Selection.border)
                .background {
                    /// Show gray color if index is equal to selection and if kind is guess
                    if selection == index, code.kind == .guess {
                        Selection.shape
                            .foregroundStyle(Selection.color)
                    }
                }
            /// If code.isHidden = true (in case of being masterCode)  foregroundStyle color is turned gray.
                .overlay {
                    Selection.shape.foregroundStyle(code.isHidden ? Color.gray : .clear)
                }
            /// Update selection when user select a guess peg
                .onTapGesture {
                    if code.kind == .guess {
                        selection = index
                    }
                }
        }
    }
    
    /// Gather parameters for selection
    /// "Constants place" 
    /// No need to create an instance thanks to static keyword.
    struct Selection {
        static let border: CGFloat = 5
        static let cornerRadius: CGFloat = 10
        static let color: Color = .gray(0.85)
        static let shape = RoundedRectangle(cornerRadius: cornerRadius)
    }
}

//#Preview {
//    CodeView()
//}
