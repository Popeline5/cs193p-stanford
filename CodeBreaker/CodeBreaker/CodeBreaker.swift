//
//  CodeBreaker.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 03/02/2026.
//

import Foundation

typealias Peg = String

enum PegType: CaseIterable, Equatable {
    case colors
    case emojis
}

/// CodeBreaker game composition:
///  - masterCode
///  - guessCode
///  - attempts
///
///  - Peg type, either colors or emojis, random.
///
///  - Peg numbers, random.
///
///  - Peg choices, an array of color name or emojis of String type depending of the type. 
struct CodeBreaker {
    
    var masterCode: Code = Code(kind: .master(isHidden: true))
    var guess: Code = Code(kind: .guess)
    var attempts: [Code] = [Code]()
    let pegChoices: [Peg]
    let pegNumbers: Int
    
    let pegType: PegType
    
    /// Creates an instance with :
    /// - a random `PegNumbers`
    /// - a random `PegType`
    /// - set `pegChoices`
    ///
    /// - masterCode with random `pegChoices`
    /// - guessCode with "clear" color (`missingPeg`)
    ///
    init() {
        self.pegNumbers = Int.random(in: 3...6)
        self.pegType = .allCases.randomElement()!
        switch pegType {
        case .colors:
            self.pegChoices = ["blue", "brown", "cyan", "green", "orange", "purple", "red", "yellow"]
        case .emojis:
            self.pegChoices = ["🐶", "🐱", "🐭", "🐮", "🐼", "🐻", "🐨", "🐯", "🦁"]
            
        }
        masterCode.randomize(from: pegChoices, numberOfPegs: pegNumbers)
        guess.pegs = Array(repeating: Code.missingPeg, count: pegNumbers)
        print(masterCode)
    }
    
    /// if last attempts equals `masterCode.pegs`, `isOver` returns true
    var isOver: Bool {
        attempts.last?.pegs == masterCode.pegs
    }
    
    /// Insert new `guess` code to `attempts`
    mutating func attemptGuess() {
        
        /// If `attempts` code doesn't already contains `guess.pegs` and if `guess.pegs` is not with `missingPeg` then put `guess` into an `attempt`variable.
        if !attempts.contains(where: { $0.pegs == guess.pegs })
            && guess.pegs != Array(repeating: Code.missingPeg, count: pegNumbers) {
            var attempt = guess
            /// Compare element of `guess` against element of `masterCode` and return an associated type of `matches` to `attempt`
            attempt.kind = .attempt(guess.match(against: masterCode))
            /// Append `attempt` variable to `attempts`
            attempts.append(attempt)
            /// Reset `guess` with current `pegNumbers`
            guess.reset(pegNumbers: pegNumbers)
            /// Check if `masterCode` is in `attempts` is true, turns its associated value `isHidden` to false.
            if isOver {
                masterCode.kind = .master(isHidden: false)
            }
        }
    }
    
    /// Set peg at index
    mutating func setGuessPeg(_ peg: Peg, at index: Int) {
        /// Guard means "I'm protecting this code against this happening"
        /// If the `index` where we are trying to set the `peg` at doesn't exist then stop and do nothing
        /// Otherwise, add `peg` at `index`
        guard guess.pegs.indices.contains(index) else { return }
        guess.pegs[index] = peg
    }
    
    /// Insert `newPeg`into `guess` otherwise insert `Code.missingPeg`
    mutating func changeGuessPeg(at index: Int) {
        let existingPeg = guess.pegs[index]
        if let indexOfExistingPegInPegChoices = pegChoices.firstIndex(of: existingPeg) {
            let newPeg = pegChoices[(indexOfExistingPegInPegChoices + 1) % pegChoices.count]
            guess.pegs[index] = newPeg
        } else {
            guess.pegs[index] = pegChoices.first ?? Code.missingPeg
        }
    }
}
