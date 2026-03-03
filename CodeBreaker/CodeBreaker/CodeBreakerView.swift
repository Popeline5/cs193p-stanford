//
//  CodeBreakerView.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 12/01/2026.
//

import SwiftUI

struct CodeBreakerView: View {
    // MARK: Data Owned by View
    @State private var game = CodeBreaker()
    
    ///I dont want an optional because it's always selected
    ///var needs to be @State because it's mutable
    ///@State always private
    @State private var selection: Int = 0
    
    //MARK: - Body
    var body: some View {
        VStack{
            view(for: game.masterCode)
            ScrollView {
                if !game.isOver {
                    view(for: game.guess)

                }
                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    view(for: game.attempts[index])
                }
            }
            
            /// `PegChooser` view, followed by a trailing closure corresponding to `onChoose` called when a peg is tapped.
            
            PegChooser(choices: game.pegChoices, game: game) { peg in
                /// The tapped peg is sent to `setGuessPeg` to add it to `guess`
                game.setGuessPeg(peg, at: selection)
                /// selection is wraps back to 0 thanks to modulo
                selection = (selection + 1) % game.masterCode.pegs.count
            }
        }
        .padding()
        
//        Button("Restart") {
//            withAnimation {
//                game = CodeBreaker()
//            }
//        }
//        .font(.system(size: 25))
    }
    
    var guessButton: some View {
        Button("Guess") {
            withAnimation {
                game.attemptGuess()
                selection = 0
            }
        }
        .font(.system(size: GuessButton.maximumFontSize))
        .minimumScaleFactor(GuessButton.scaleFactor)
    }
    
    /// Creates a view for any code kind (master, guess, attempt), guess button and matchmarkers
    func view(for code: Code) -> some View {
        HStack {
            
            CodeView(code: code, game: game, selection: $selection)

            Rectangle().foregroundStyle(Color.clear).aspectRatio(1, contentMode: .fit)
                .overlay {
                    if let matches = code.matches {
                        MatchMarkers(matches: matches)
                    } else {
                        if code.kind == .guess {
                            guessButton
                        }
                    }
                }
        }
    }
    
    /// "Constants place"
    /// Gathered
    /// Check if still needed or not
    struct GuessButton {
        static let minimumFontSize: CGFloat = 8
        static let maximumFontSize: CGFloat = 80
        static let scaleFactor = minimumFontSize / maximumFontSize
    }
}

extension Color {
    static func gray(_ brightness: CGFloat) -> Color {
        return Color(hue: 148/360, saturation: 0, brightness: brightness)
    }
}

#Preview {
    CodeBreakerView()
}
