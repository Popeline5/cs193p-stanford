//
//  ContentView.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 18/02/2026.
//

import SwiftUI

struct ContentView: View {
    
    //MARK: Data In
    //@Environment(\.words) var words
    
    let game: CodeBreaker
    
    //MARK: Data Owned by Me
    @State private var selection: Int = 0
    @State private var checker = UITextChecker()
    @State private var geometryReaderOn: Bool = false

    //MARK: - Body

    var body: some View {
        Group {
            VStack{
                if !game.isOver {
                    view(for: game.masterCode)
                        .animation(.spring(duration: 3, bounce: 0.3), value: game.masterCode.isHidden)
                } else {
                    Text("WINNER!")
                        .font(.largeTitle)
                        .fontWeight(.black)
                        .fontDesign(.rounded)
                        .foregroundStyle(Color(red: 150/255, green: 0/255, blue: 20/255))
                }
                
                ScrollView {
                    if !game.isOver {
                        view(for: game.guess)
                    }
                    //                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    //                    view(for: game.attempts[index])
                    //                }
                    
                    ForEach(game.attempts, id: \.pegs) { attempt in
                        view(for: attempt)
                    }
                }
                
                if !game.isOver {
                    /// `PegChooser` view, with `onChoose` parameter called when a peg is tapped.
                    PegChooser(game: game, geometryReaderOn: geometryReaderOn, onChoose: changePegAtSelection)
                    /// Custom transition, see UIExtension
                        .transition(.pegChooser)
                        .frame(maxHeight: 90)
                }
                
                //            if !game.isOver {
                //                /// `PegChooser` view, followed by a trailing closure corresponding to `onChoose` called when a peg is tapped.
                //                PegChooser(game: game, selection: selection) { peg in
                //                    /// The tapped peg is sent to `setGuessPeg` to add it to `guess
                //                    game.setGuessPeg(peg, at: selection)
                //                    /// selection is wraps back to 0 thanks to modulo
                //                    selection = (selection + 1) % game.masterCode.pegs.count
                //                }
                //            }
            }
            .padding()
            .onAppear() {
                setup()
            }
            .padding()
            
            HStack(spacing: 50) {
                Button("Restart") {
                    game.isOver = false
                    setup()
                    game.masterCode.kind = .master(isHidden: true)
                    game.attempts.removeAll()
                }
                .font(.title3)
                .fontDesign(.rounded)
                .fontWeight(.bold)
                .foregroundStyle(Color(red: 150/255, green: 0/255, blue: 20/255))
                .buttonStyle(.bordered)
                .tint(Color(red: 141/255, green: 189/255, blue: 207/255))
                if !game.isOver {
                    guessButton
                }
//                Button("Geometry") {
//                    if geometryReaderOn == true {
//                        geometryReaderOn = false
//
//                    } else if geometryReaderOn == false {
//                        geometryReaderOn = true
//                    }
//                    //GeometryReaderTest()
//                }
//                .font(.title3)
//                .fontDesign(.rounded)
//                .fontWeight(.bold)
//                .foregroundStyle(Color(red: 150/255, green: 0/255, blue: 20/255))
//                .buttonStyle(.bordered)
//                .tint(Color(red: 141/255, green: 189/255, blue: 207/255))
                
            }
//            Rectangle()
//                .frame(width: UIScreen.width, height: UIScreen.height)
        }
       
        //.background(Color(red: 141/255, green: 189/255, blue: 207/255))
        //.ignoresSafeArea()
    }
    
//    private var pegMatchingChoiceText: String {
//        switch game.pegMatchingChoice {
//        case .emoji:
//            return "Emoji"
//        case .trafficLight:
//            return "Traffic Light"
//        }
//    }
    
    var guessButton: some View {
        Button("Guess") {
            let guess = game.guess.word
            print(game.guess.pegs)
            print(guess)
            if checker.isAWord(guess.lowercased()) {
                game.attemptGuess()
                game.lastModified = .now
                selection = 0
            } else {
                print("It's not an english word")
            }
        }
        .font(.title3)
        .fontDesign(.rounded)
        .fontWeight(.bold)
        .foregroundStyle(Color(red: 150/255, green: 0/255, blue: 20/255))
        .buttonStyle(.bordered)
        .tint(Color(red: 141/255, green: 189/255, blue: 207/255))
//        .lineLimit(1)
//        .foregroundStyle(.cherry)
//        .font(.system(size: GuessButton.maximumFontSize))
//        .minimumScaleFactor(GuessButton.scaleFactor)
    }
    
    struct GuessButton {
        static let minimumFontSize: CGFloat = 8
        static let maximumFontSize: CGFloat = 80
        static let scaleFactor = minimumFontSize / maximumFontSize
    }
    
    func changePegAtSelection(to peg: Peg) {
        game.setGuessPeg(peg, at: selection)
        selection = (selection + 1) % game.masterCode.pegs.count
    }
    
    func view(for code: Code) -> some View {
        HStack {
            CodeView(code: code, game: game, geometryReaderOn: geometryReaderOn, selection: $selection )
            
//            Rectangle().foregroundStyle(Color.clear).aspectRatio(1, contentMode: .fit)
//                .overlay{
//                    if code.kind == .guess {
//                        guessButton
//                    }
//                }
        }
    }
    
//    func setup() {
//        if let randomWord = Words.shared.random(length: game.wordLength) {
//                print("word: \(randomWord)")
//                game.masterCode.pegs = randomWord.map { String($0)}
//                game.guess.pegs = Array(repeating: "", count: game.masterCode.pegs.count)
//            }
//        }
    
    func setup() {
        let randomWord = Words.shared.random(length: game.wordLength)
        print("word: \(randomWord)")
        game.masterCode.pegs = randomWord.map { String($0)}
        game.guess.pegs = Array(repeating: "", count: game.masterCode.pegs.count)
    }
}

extension ShapeStyle where Self == Color {
    public static var cherry: Color {
        Color(red: 150/255, green: 0/255, blue: 20/255)
    }
}

/// `traits` creates a preview modifier 
#Preview(traits: .swiftData) {
    ///Preview needs a container because it uses a `@Model` CodeBreaker
    @Previewable @State var game = CodeBreaker()
    NavigationStack {
        ContentView(game: game)
    }
}
