////
////  GeometryReaderTest.swift
////  BreakTheWords
////
////  Created by Pauline de Mortain on 11/03/2026.
////
//
//import SwiftUI
//
//struct GeometryReaderTest: View {
////    @State private var width: CGSize
////    @State private var height: CGSize
//    
//    //MARK: Data In
//    @Environment(\.words) var words
//    
//    let game: CodeBreaker
//    let geometryReaderOn: Bool
//    
//    //MARK: Data Owned by Me
//    @State private var selection: Int = 0
//    @State private var checker = UITextChecker()
//
//    //MARK: - Body
//
//    var body: some View {
//        
//        Group {
//            VStack{
//                if !game.isOver {
//                    view(for: game.masterCode)
//                        .background (
//                            GeometryReader { proxy in
//                                ZStack(alignment: .center) {
//                                    Color.blue
//                                    size(width: proxy.size.width, height: proxy.size.height)
//                                }
//                            }
//                        )
//
//                        .animation(.spring(duration: 3, bounce: 0.3), value: game.masterCode.isHidden)
//                } else {
//                    Text("WINNER!")
//                        .font(.largeTitle)
//                        .fontWeight(.black)
//                        .fontDesign(.rounded)
//                        .foregroundStyle(Color(red: 150/255, green: 0/255, blue: 20/255))
//                }
//                
//                ScrollView {
//                    if !game.isOver {
//                        view(for: game.guess)
//                    }
//                    
//                    ForEach(game.attempts.indices.reversed(), id: \.self) { index in
//                        view(for: game.attempts[index])
//                    }
//                    
//                    ForEach(game.attempts, id: \.pegs) { attempt in
//                        view(for: attempt)
//                    }
//                }
//                
//                if !game.isOver {
//                    /// `PegChooser` view, with `onChoose` parameter called when a peg is tapped.
//                    PegChooser(game: game, geometryReaderOn: geometryReaderOn, onChoose: changePegAtSelection)
//                    /// Custom transition, see UIExtension
//                        .transition(.pegChooser)
//                        .frame(maxHeight: 90)
//                }
//                
//                //            if !game.isOver {
//                //                /// `PegChooser` view, followed by a trailing closure corresponding to `onChoose` called when a peg is tapped.
//                //                PegChooser(game: game, selection: selection) { peg in
//                //                    /// The tapped peg is sent to `setGuessPeg` to add it to `guess
//                //                    game.setGuessPeg(peg, at: selection)
//                //                    /// selection is wraps back to 0 thanks to modulo
//                //                    selection = (selection + 1) % game.masterCode.pegs.count
//                //                }
//                //            }
//            }
//            .background (
//                GeometryReader { proxy in
//                    ZStack(alignment: .center) {
//                        Color.yellow
//                        size(width: proxy.size.width, height: proxy.size.height)
//                    }
//                }
//            )
//            .padding()
//            .onAppear() {
//                setup()
//            }
//            .padding()
//            
//            HStack(spacing: 4) {
//                if !game.isOver {
//                    guessButton
//                }
//                Button("Geometry") {
//                    //GeometryReaderTest()
//                }
//                .font(.title3)
//                .fontDesign(.rounded)
//                .fontWeight(.bold)
//                .foregroundStyle(Color(red: 150/255, green: 0/255, blue: 20/255))
//                .buttonStyle(.bordered)
//                .tint(Color(red: 141/255, green: 189/255, blue: 207/255))
//                Button("Restart") {
//                    setup()
//                    game.masterCode.kind = .master(isHidden: true)
//                    game.attempts.removeAll()
//                }
//                .font(.title3)
//                .fontDesign(.rounded)
//                .fontWeight(.bold)
//                .foregroundStyle(Color(red: 150/255, green: 0/255, blue: 20/255))
//                .buttonStyle(.bordered)
//                .tint(Color(red: 141/255, green: 189/255, blue: 207/255))
//                
//            }
////            Rectangle()
////                .frame(width: UIScreen.width, height: UIScreen.height)
//        }
//        
//        
//        
////        GeometryReader { geometry in
////            HStack(spacing: 0) {
////                Text("Left")
////                    .font(.largeTitle)
////                    .foregroundStyle(.black)
////                    .frame(width: geometry.size.width * 0.33)
////                    .background(.yellow)
////                Text("Right")
////                    .font(.largeTitle)
////                    .foregroundStyle(.black)
////                    .frame(width: geometry.size.width * 0.67)
////                    .background(.orange)
////            }
////        }
////        .frame(height: 50)
//        
////        GeometryReader { geometry in
////            PegView(peg: "\(String(format: "%.0f",geometry.size.width))" +
////                "\n" +
////                "\(String(format: "%.0f",geometry.size.height))")
////                //.padding()
////                .font(.title)
////                .foregroundStyle(.black)
////                .background(.yellow)
////                .frame(width: geometry.size.width, height:geometry.size.width)
////        }
//        
////        PegView(peg: "L")
////        .background(
////            GeometryReader { proxy in
////              Color.yellow // Create a transparent view matching the parent's size
////                let _ = print(proxy.size)
//////                .task(id: proxy.size) {
//////                  //size = proxy.size
//////                    //GeometryReader(size: \(proxy.size) )
//////// Capture the size and monitor changes
//////                }
////            }
////          )
//        
////        GeometryReader { geometry in
////            PegView(peg: "L")
////        }
//        
////        GeometryReader { geometry in
////            VStack(spacing: 0) {
////                Text("\(String(format: "%.0f",geometry.size.width))")
////                Text("\(String(format: "%.0f",geometry.size.height))")
////                let _ = print(geometry.size)
////            }
////            //.padding()
////            .font(.title)
////            .foregroundStyle(.black)
////            .background(.yellow)
////            .frame(width: geometry.size.width * 0.33, height:geometry.size.width * 0.67)
////
////        }
//        //.frame(height: 50)
//    }
//    
//    func view(for code: Code) -> some View {
//        HStack {
//            CodeView(code: code, game: game, geometryReaderOn: geometryReaderOn, selection: $selection )
//            
////            Rectangle().foregroundStyle(Color.clear).aspectRatio(1, contentMode: .fit)
////                .overlay{
////                    if code.kind == .guess {
////                        guessButton
////                    }
////                }
//        }
//    }
//    
//    @ViewBuilder
//    func size(width: CGFloat, height: CGFloat) -> some View {
//            VStack() {
////                ZStack(alignment: .center) {
//                    Text("\(String(format: "%.0f", width))")
//                    Text("\(String(format: "%.0f", height))")
//                //}
//                
//                //.frame(maxWidth: .infinity, alignment: .center)
//                
//            }
//        .foregroundStyle(.black)
//        //.frame(maxWidth: .infinity, alignment: .center)
//
//
//    }
//    func setup() {
//        let randomWord = words.random(length: game.wordLength) ?? "NONE"
//        print("word: \(randomWord)")
//        game.masterCode.pegs = randomWord.map { String($0)}
//        game.guess.pegs = Array(repeating: "", count: game.masterCode.pegs.count)
//    }
//    var guessButton: some View {
//        Button("Guess") {
//            let guess = game.guess.pegs.joined()
//            print(game.guess.pegs)
//            print(guess)
//            if checker.isAWord(guess.lowercased()) {
//                game.attemptGuess()
//                game.lastModified = .now
//                selection = 0
//            } else {
//                print("It's not an english word")
//            }
//        }
//        .font(.title3)
//        .fontDesign(.rounded)
//        .fontWeight(.bold)
//        .foregroundStyle(Color(red: 150/255, green: 0/255, blue: 20/255))
//        .buttonStyle(.bordered)
//        .tint(Color(red: 141/255, green: 189/255, blue: 207/255))
////        .lineLimit(1)
////        .foregroundStyle(.cherry)
////        .font(.system(size: GuessButton.maximumFontSize))
////        .minimumScaleFactor(GuessButton.scaleFactor)
//    }
//    func changePegAtSelection(to peg: Peg) {
//        game.setGuessPeg(peg, at: selection)
//        selection = (selection + 1) % game.masterCode.pegs.count
//    }
//}
//
//#Preview {
////    var width: CGSize = .zero
////    var height: CGSize = .zero
//    //GeometryReaderTest(/*width: /*width*/, height: /*height*/*/)
//    @Previewable @State var game = CodeBreaker()
//    NavigationStack {
//        GeometryReaderTest(game: game)
//    }
//}
