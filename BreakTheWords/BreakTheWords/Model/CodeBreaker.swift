//
//  CodeBreaker.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 18/02/2026.
//

import Foundation
import SwiftData

typealias Peg = String

enum PegMatchingChoice: String {
    case emoji = "emoji"
    case trafficLight = "trafficLight"
}

@Model final class CodeBreaker {
    
    var name: String = ""
    @Relationship(deleteRule: .cascade) var masterCode: Code = Code(kind: .master(isHidden: true))
    @Relationship(deleteRule: .cascade) var guess: Code = Code(kind: .guess)
    /// Put underscore because otherwise changing attempts will break my code in everywhere I'm using attempts in my code
    @Relationship(deleteRule: .cascade, inverse: \Code.game) var _attempts: [Code] = []
    var pegMatchingChoiceRawValue: String = "emoji"/*PegMatchingChoice.trafficLight.rawValue*/

    var wordLength: Int = 5
    @Transient var lastModified: Date = Date.now
    var lastAttemptDate: Date?
    var isOver: Bool = false
    
    var attempts: [Code] {
        get { _attempts.sorted { $0.timestamp > $1.timestamp} }
        set { _attempts = newValue}
    }
    
//    var isOver: Bool {
//        attempts.first?.pegs == masterCode.pegs
//    }
    
    init(name: String = ""/*, pegChoices: [Peg]*/) {
        self.name = name
//        self.pegChoices = pegChoices
//        masterCode.randomize(from: pegChoices)
//        print(masterCode)
    }
    
    init() { }
    
//    init(name: String = "CodeBreaker") {
//        self.name = name
//        self.masterCode = Code(kind: .master(isHidden: true))
//        self.guess = Code(kind: .guess)
//        self._attempts = []
//    }
    
    func attemptGuess() {
        /// If `attempts` code doesn't already contains `guess.pegs` and if `guess.pegs` is not with `missingPeg` then put `guess` into an `attempt`variable.
        if !attempts.contains(where: { $0.pegs == guess.pegs })
            && guess.pegs != Array(repeating: "", count: masterCode.pegs.count) {
            //Make a copy of guess
            let attempt = Code(
                kind: .attempt(guess.match(against: masterCode)),
                pegs: guess.pegs)
//            /// Compare element of `guess` against element of `masterCode` and return an associated type of `matches` to `attempt
//            attempt.kind = .attempt(guess.match(against: masterCode))
            /// Append `attempt` variable to `attempts`
            attempts.insert(attempt, at: 0)
            lastAttemptDate = Date.now

            /// Reset `guess` with current `pegNumbers`
            guess.reset(pegNumbers: masterCode.pegs.count)
            
            if attempts.first?.pegs == masterCode.pegs {
                isOver = true
                masterCode.kind = .master(isHidden: false)
            }
            /// Check if `masterCode` is in `attempts` is true, turns its associated value `isHidden` to false.
//            if isOver {
//                masterCode.kind = .master(isHidden: false)
//            }
        }
    }
    
//    func attemptGuess() {
//        /// If `attempts` code doesn't already contains `guess.pegs` and if `guess.pegs` is not with `missingPeg` then put `guess` into an `attempt`variable.
//        guard !attempts.contains(where: { $0.pegs == guess.pegs }) else { return }
//        let attempt = Code(
//            kind: .attempt(guess.match(against: masterCode)),
//            pegs: guess.pegs)
//        /// ??? Change  comment -> Append `attempt` variable to `attempts`
//        attempts.insert(attempt, at: 0)
//        lastAttemptDate = .now
//        /// Reset `guess`
//        guess.reset()
//        /// Check if `masterCode` is in `attempts` is true, turns its associated value `isHidden` to false.
//        if attempts.first?.pegs == masterCode.pegs {
//            isOver = true
//            endTime = .now
//            masterCode.kind = .master(isHidden: false)
//            pauseTimer()
//        }
//    }
    
    func setGuessPeg(_ peg: Peg, at index: Int) {
        /// Guard means "I'm protecting this code against this happening"
        /// If the `index` where we are trying to set the `peg` at doesn't exist then stop and do nothing
        /// Otherwise, add `peg` at `index`
        guard guess.pegs.indices.contains(index) else { return }
        guess.pegs[index] = peg
    }
    
}
    

