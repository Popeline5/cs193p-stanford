//
//  CodeBreakerView.swift
//  CodeBreaker
//
//  Created by CS193p Instructor on 3/31/25.
//

import SwiftUI

struct CodeBreakerView: View {
    
    // MARK: Data In
    @Environment(\.scenePhase) var scenePhase
    @Environment(\.sceneFrame) var sceneFrame

    
    // MARK: Data Shared with Me
    /// The pointer is a constant not the things it points to
    let game: CodeBreaker
    
    // MARK: Data Owned by Me
    
    ///I dont want an optional because it's always selected
    ///`@State` because it's mutable
    ///`@State` always private
    @State private var selection: Int = 0
    @State private var restarting = false
    @State private var hideMostRecentMarkers = false
    
    // MARK: - Body
    
    var body: some View {
        VStack {
            
            CodeView(code: game.masterCode) {}
            ScrollView {
                if !game.isOver {
                    CodeView(code: game.guess, selection: $selection) {
                        /// Uses default system’s default font
                        /// Adapt to the user’s preferred text size but not less than 10
                        Button("Guess", action: guess).flexibleSystemFont(minimum: 10)
                    }
                    /// if restarting fades out
                    .opacity(restarting ? 0 : 1)
                    /// if `game.attempts.count` changes then set the animation to nil
                    .animation(nil, value: game.attempts.count)
                }
                ForEach(game.attempts, id: \.pegs) { attempt in
                    CodeView(code: attempt) {
                        /// Creates a view for matchmarkers
                        /// if `hideMostRecentMarkers` is false, it evaluates to true
                        /// if the pegs of the current attempt are not equal to the pegs of the most recent attempt, it evaluates to true
                        /// `showMarkers` evaluates to true if either one is true
                        let showMarkers = !hideMostRecentMarkers || attempt.pegs != game.attempts.first?.pegs
                        if showMarkers, let matches = attempt.matches {
                            MatchMarkers(matches: matches)
                        }
                    }
                    /// Custom transition, see UIExtension
                    .transition(.attempt(game.isOver))
                }
            }
            GeometryReader { geometry in
                if !game.isOver {
                    /// `PegChooser` view, with `onChoose` parameter called when a peg is tapped.
                    /// Computes the vertical distance from the top of this chooser area to the bottom of the screen.
                    let offset = sceneFrame.maxY - geometry.frame(in: .global).minY
                    PegChooser(choices: game.pegChoices, onChoose: changePegAtSelection)
                        /// Custom transition, see UIExtension
                        /// Uses that distance so the Peg​Chooser slides in/out from just below the screen, regardless of device size.
                        .transition(.offset(x: 0, y: offset))
                }
            }
            .aspectRatio(CGFloat(game.pegChoices.count), contentMode: .fit)
            .frame(maxHeight: 90)
        }
        .gesture(pegChoosingDial)
        .trackElapsedTime(in: game)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Restart", systemImage: "arrow.circlepath", action: restart)
            }
            ToolbarItem {
                Button("Save", systemImage: "square.and.arrow.down") {
                    // write JSON of this game out into the documents directory
                    if let json = try? JSONEncoder().encode(game) {
                        let url = URL.documentsDirectory
                            .appendingPathComponent(game.name)
                            .appendingPathExtension("json")
                        try? json.write(to: url)
                    }
                }
            }
            ToolbarItem {
                /// Displays the time elapsed between startTime and endTime.
                ElapsedTime(startTime: game.startTime, endTime: game.endTime, elapsedTime: game.elapsedTime)
                    /// Monospaced fonts have characters that occupy the same width, which is useful for displaying numbers or code-like content in a consistent, aligned way.
                    .monospaced()
                    /// Restricts to a single line
                    .lineLimit(1)
            }
        }
        .padding()
    }
    
    /// This defines a rotation gesture that lets you cycle through peg choices by twisting two fingers.
    var pegChoosingDial: some Gesture {
        ///  Rotate​Gesture() provides a continuous rotation value in degrees as the user rotates.
        RotateGesture()
            .onChanged { value in
                /// abs(value​.rotation​.degrees) / 90 turns that rotation into a step count: every ~90° is one step.
                /// Int(...) % game​.peg​Choices​.count wraps that step count so it stays within the peg choices array.
                let pegChoiceIndex = Int(abs(value.rotation.degrees) / 90) % game.pegChoices.count
                /// Updates the currently selected peg in the guess.
                game.guess.pegs[selection] = game.pegChoices[pegChoiceIndex]
            }
    }
    
    /// Takes the tapped peg and sent it to `setGuessPeg` to add it to `guess
    /// Selection is moving on the right
    /// Selection is wraps back to 0 thanks to modulo when arriving at the end
    func changePegAtSelection(to peg: Peg) {
        game.setGuessPeg(peg, at: selection)
        selection = (selection + 1) % game.masterCode.pegs.count
    }
    
    func restart() {
        ///Apply to every single things that are changing
        withAnimation(.restart) {
            restarting = game.isOver
            game.restart()
            selection = 0
            game.masterCode.kind = .master(isHidden: true)
        } completion : {
            withAnimation(.restart) {
                restarting = false
            }
        }
    }
    
    func guess() {
        withAnimation(.guess) {
            game.attemptGuess()
            selection = 0
            hideMostRecentMarkers = true
        } completion: {
            withAnimation(.guess) {
                hideMostRecentMarkers = false
            }
        }
    }
}

/// For our model to still think it use color
/// The model stores pegs as hex strings so they’re easy to persist and encode. But the UI wants to work with Color. This extension bridges the two.
extension CodeBreaker {
    /// Convenience marks a secondary initializer for a class.
    /// Lets you create a Code​Breaker using [​Color] directly. It converts each Color to its hex string via .hex and then calls the existing initializer.
    convenience init(name: String = "CodeBreaker", pegChoices: [Color]) {
        self.init(name: name, pegChoices: pegChoices.map(\.hex))
    }
    /// A computed property to read/write the stored strings as colors:
    /// • get maps each hex string to a Color. If a string can’t be decoded, it falls back to .clear.
    /// • set maps each Color back to its hex string before storing.
    var pegColorChoices: [Color] {
        get { pegChoices.map { Color(hex: $0) ?? .clear}}
        set { pegChoices = newValue.map(\.hex)}
    }
}

#Preview(traits: .swiftData) {
    @Previewable @State var game = CodeBreaker(name: "Preview", pegChoices: [.blue, .red, .orange])
    NavigationStack {
        CodeBreakerView(game: game)
    }
}
