//
//  Code.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 10/02/2026.
//

// Refactor -> Exctract to file

import SwiftUI

/// Code made of `pegs`, with either a `master`, a `guess`, an `attempt` or unknown type.
///
/// Master kind has an associated type of Bool `isHidden`
/// Attempt kind has an associated type of Array `Match`
struct Code {
    var kind: Kind
    var pegs: [String] = Array(repeating: Code.missingPeg, count: 4)
    
    static let missingPeg: String = "clear"
    
    enum Kind: Equatable {
        case master(isHidden: Bool)
        case guess
        case attempt([Match])
        case unknown
    }
    
    var matches: [Match]? {
        switch kind {
        case .attempt(let matches): return matches
        default: return nil
        }
    }
    
    var isHidden: Bool {
    switch kind {
    case .master(let isHidden): return isHidden
    default: return false
    }
}
    
    /// Select randomly some number of elements from `pegChoices` and insert it into `pegs` otherwise insert some number of Code.missing
    mutating func randomize(from pegChoices: [String], numberOfPegs count: Int) {
        pegs = Array(repeating: Code.missingPeg, count: count)
        
        /// ??? Why "where index < count"
        for index in pegChoices.indices where index < count {
            pegs[index] = pegChoices.randomElement() ?? Code.missingPeg
        }
    }
    
    /// Reset the array of `pegs` into clear color.
    mutating func reset(pegNumbers: Int) {
        pegs = Array(repeating: Code.missingPeg, count: pegNumbers)
    }
    
    /// Compare element of `guess` against element of `otherCode` which is`masterCode` and return an array of`matches`
    func match(against otherCode: Code) -> [Match] {
        /// Creates a mutable copy of `masterCode`
        var pegsToMatch = otherCode.pegs
        
        /// Reverse pegs indices, otherwise when you remove a value the next value will slide to the empty index and it will be skipped at the next iteration.
        /// Map the values of guess and when it's equal to the value of masterCode copy at the same index, remove the value from masterCode copy and add .exact to `backwardsExactMatches`
        /// Else return `.nomatch`
        let backwardsExactMatches =  pegs.indices.reversed().map { index in
            if pegsToMatch.count > index, pegsToMatch[index] == pegs[index] {
                pegsToMatch.remove(at:index)
                return Match.exact
            } else {
                return .nomatch
            }
        }
        /// Reverse the current array of matches
        /// Map `pegs` of `guess`
        /// If .nomatch, find the first value of peg[index] in pegsToMatch, if you find it add .inexact to exactMatches
        /// else return current value at index in `exactMatches` which is `.nomatch`
        /// map returns an entire new collection (it never modifies the current one)
        let exactMatches = Array(backwardsExactMatches.reversed())
        return pegs.indices.map { index in
            if exactMatches[index] != .exact, let matchIndex = pegsToMatch.firstIndex(of: pegs[index]) {
                pegsToMatch.remove(at: matchIndex)
                return .inexact
            } else {
                return exactMatches[index]
            }
        }
    }
}
