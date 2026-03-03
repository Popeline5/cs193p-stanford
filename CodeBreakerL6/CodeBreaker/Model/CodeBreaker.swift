//
//  CodeBreaker.swift
//  CodeBreaker
//
//  Created by CS193p Instructor on 4/9/25.
//

import Foundation
import SwiftUI
import SwiftData

typealias Peg = String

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
///
/// If any changes, view is re-rendered thanks to @Observable
@Model final class CodeBreaker {
    var name: String = ""
    /// A to‑one relationship. Each game has one master code.
    ///    .cascade means if the game is deleted, the master code is deleted too.
    @Relationship(deleteRule: .cascade) var masterCode: Code = Code(kind: .master(isHidden: true))
    @Relationship(deleteRule: .cascade) var guess: Code = Code(kind: .guess)
    /// A to‑many relationship: all the attempts for the game.
    /// inverse: \​Code​.game connects this back to the game property - Each Code in _attempts is linked back to its owning Code​Breaker via Code​.game.
    /// Here _attempts is just the backing stored property
    @Relationship(deleteRule: .cascade, inverse: \Code.game) var _attempts: [Code] = []
    var pegChoices: [Peg] = []
    /// Tells SwiftData not to persist that property
    @Transient var startTime: Date?
    var endTime: Date?
    var elapsedTime: TimeInterval = 0
    var lastAttemptDate: Date? = Date.now
    var isOver: Bool = false

    /// Creates an instance with :
    /// - a random `PegNumbers`
    /// - a random `PegType`
    /// - set `pegChoices`
    ///
    /// - masterCode with random `pegChoices`
    /// - guessCode with "clear" color (`missingPeg`)
    ///
    init(name: String = "Code Breaker", pegChoices: [Peg]) {
        self.name = name
        self.pegChoices = pegChoices
        masterCode.randomize(from: pegChoices)
        print(masterCode)
    }
    
    init() { }
    
    func updateElapsedTime() {
        pauseTimer()
        startTimer()
    }
    
    func startTimer() {
        if startTime == nil, !isOver {
            startTime = .now
            elapsedTime += 0.00001
        }
    }
    
    func pauseTimer() {
        if let startTime {
            elapsedTime += Date.now.timeIntervalSince(startTime)
        }
        startTime = nil
    }
    
    var attempts: [Code] {
        get { _attempts.sorted { $0.timestamp > $1.timestamp} }
        set { _attempts = newValue}

    }
    /// if last attempts equals `masterCode.pegs`, `isOver` returns true
//    var isOver: Bool {
//        attempts.first?.pegs == masterCode.pegs
//    }
        
    func restart() {
        masterCode.kind = .master(isHidden: true)
        masterCode.randomize(from: pegChoices)
        guess.reset()
        attempts.removeAll()
        startTime = .now
        endTime = nil
        elapsedTime = 0
        isOver = false
    }
    
    /// Insert new `guess` code to `attempts`
    func attemptGuess() {
        /// If `attempts` code doesn't already contains `guess.pegs` and if `guess.pegs` is not with `missingPeg` then put `guess` into an `attempt`variable.
        guard !attempts.contains(where: { $0.pegs == guess.pegs }) else { return }
        let attempt = Code(
            kind: .attempt(guess.match(against: masterCode)),
            pegs: guess.pegs)
        /// ??? Change  comment -> Append `attempt` variable to `attempts`
        attempts.insert(attempt, at: 0)
        lastAttemptDate = .now
        /// Reset `guess`
        guess.reset()
        /// Check if `masterCode` is in `attempts` is true, turns its associated value `isHidden` to false.
        if attempts.first?.pegs == masterCode.pegs {
            isOver = true
            endTime = .now
            masterCode.kind = .master(isHidden: false)
            pauseTimer()
        }
    }
    
    /// Set peg at index
    func setGuessPeg(_ peg: Peg, at index: Int) {
        /// Guard means "I'm protecting this code against this happening"
        /// If the `index` where we are trying to set the `peg` at doesn't exist then stop and do nothing
        /// Otherwise, add `peg` at `index`
        guard guess.pegs.indices.contains(index) else { return }
        guess.pegs[index] = peg
    }
}
