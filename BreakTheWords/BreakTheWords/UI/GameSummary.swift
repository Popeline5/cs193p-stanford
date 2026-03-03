//
//  GameSummary.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 04/03/2026.
//

import SwiftUI

struct GameSummary: View {
    // MARK: Data In
    let game: CodeBreaker
    //let geometryReaderOn: Bool
   //@ViewBuilder let lastAttempt: Code?
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Game \(game.name) . ^[\(game.attempts.count) attempts](inflect: true) . \(game.wordLength) letters")
            if game.isOver {
                Text("WINNER!")
                    .font(.largeTitle)
                    .fontWeight(.black)
                    .fontDesign(.rounded)
                    .foregroundStyle(Color(red: 150/255, green: 0/255, blue: 20/255))
            }
            //game.attempts.last
            //lastAttempt
            //LastAttemptView(game: game)
            //Text("WORD")
        }
    }
    
//    private var pegMatchingChoiceText: String {
//        switch game.pegMatchingChoice {
//        case .emoji:
//            return "Emoji"
//        case .trafficLight:
//            return "Traffic Light"
//        }
//    }
}

#Preview(traits: .swiftData) {
    List {
        GameSummary(/*game: CodeBreaker(name: "Preview", pegChoices: [.red, .cyan, .yellow])*/game: CodeBreaker())
    }
    
    List {
        GameSummary(game: CodeBreaker()/*game: CodeBreaker(name: "Preview", pegChoices: [.red, .cyan, .yellow])*/)
    }
    .listStyle(.plain)
}
