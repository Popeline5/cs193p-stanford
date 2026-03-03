//
//  Code.swift
//  CodeBreaker
//
//  Created by CS193p Instructor on 4/16/25.
//

import Foundation
import SwiftData

/// Code made of `pegs`, with either a `master`, a `guess`, an `attempt` or unknown type.
///
/// Master kind has an associated type of Bool `isHidden`
/// Attempt kind has an associated type of Array `Match`
@Model final class Code {
    var _kind: String = Kind.unknown.description
    var pegs: [Peg] = []
    var timestamp = Date.now
    var game: CodeBreaker?
    
    var kind: Kind {
        get { return Kind(_kind)}
        set { _kind = newValue.description}
    }
    
    init() { }
    
    init(kind: Kind, pegs: [Peg] = Array(repeating: Code.missingPeg, count: 4)) {
        self.pegs = pegs
        self.kind = kind
    }
    
    static let missingPeg: Peg = ""
    
    /// Select randomly some number of elements from `pegChoices` and insert it into `pegs` otherwise insert some number of Code.missing
    func randomize(from pegChoices: [Peg]) {
        for index in pegs.indices {
            pegs[index] = pegChoices.randomElement() ?? Code.missingPeg
        }
        print(self)
    }
    
    var isHidden: Bool {
        switch kind {
        case .master(let isHidden): return isHidden
        default: return false
        }
    }
    
    /// Reset the array of `pegs` into clear color.
    func reset() {
        pegs = Array(repeating: Code.missingPeg, count: 4)
    }
    
    var matches: [Match]? {
        switch kind {
        case .attempt(let matches): return matches
        default: return nil
        }
    }
    
    /// Compare element of `guess` against element of `otherCode` which is`masterCode` and return an array of`matches`
    func match(against otherCode: Code) -> [Match] {
        /// Creates a mutable copy of `masterCode`
        var pegsToMatch = otherCode.pegs
        
        /// Reverse pegs indices, otherwise when you remove a value the next value will slide to the empty index and it will be skipped at the next iteration.
        /// Map the values of guess and when it's equal to the value of masterCode copy at the same index, remove the value from masterCode copy and add .exact to `backwardsExactMatches`
        /// Else return `.nomatch`
        let backwardsExactMatches = pegs.indices.reversed().map { index in
            if pegsToMatch.count > index, pegsToMatch[index] == pegs[index] {
                pegsToMatch.remove(at: index)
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
enum Match: String {
    case nomatch
    case exact
    case inexact
}


