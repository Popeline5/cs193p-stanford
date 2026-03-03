//
//  LastAttemptView.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 03/03/2026.
//

//import SwiftUI
//
//struct LastAttemptView: View {
//    let game: CodeBreaker
//    //let geometryReaderOn: Bool
//    
//    
//    @State private var selection = 0
//    
//    var body: some View {
//        HStack {
//            if let last = game.attempts.last {
//                CodeView(code: last, game: game, geometryReaderOn: false, selection: $selection )
//                    .aspectRatio(1, contentMode: .fit)
//                    .frame(maxWidth: .infinity, alignment: .leading)
//            } else /*if let guessLine = game.guess */{
//                
//                CodeView(code: Code(
//                    kind: .unknown,
//                    pegs: Array(repeating: "",
//                    count: game.wordLength)
//                )
//                         , game: game
//                         ,geometryReaderOn: false
//
//                         , selection: $selection
//                )
//                        .aspectRatio(1, contentMode: .fit)
//                        .frame(maxWidth: .infinity, alignment: .leading)
//                }
//            }
//        }
//    }
//
//#Preview(traits: .swiftData) {
//    LastAttemptView(game: CodeBreaker())
//}
