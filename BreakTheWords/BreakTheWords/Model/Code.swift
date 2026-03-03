//
//  Code.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 21/02/2026.
//

import Foundation
import SwiftData

@Model final class Code {
    var _kind: String = Kind.unknown.description
    var pegs: [Peg] = []
    var timestamp = Date.now
    var game: CodeBreaker?
    
    var kind: Kind {
        get { return Kind(_kind)}
        set { _kind = newValue.description}
    }
    
    var word: String {
        get { pegs.joined() }
        set { pegs = newValue.map { String($0) } }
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
    
    static let missing: Peg = ""
    
    init() { }
    
    init(kind: Kind, pegs: [Peg] = Array(repeating: Code.missing, count: 4)) {
        self.pegs = pegs
        self.kind = kind
    }
    
    /// Reset the array of `pegs` into clear color.
    func reset(pegNumbers: Int) {
        pegs = Array(repeating: "", count: pegNumbers)
    }
    
    /// Compare element of `guess` against element of `otherCode` which is`masterCode` and return an array of`matches`
    func match(against otherCode: Code) -> [Match] {
        /// Creates a mutable copy of `masterCode`
        var pegsToMatch = otherCode.pegs
        
        /// Reverse pegs indices, otherwise when you remove a value the next value will slide to the empty index and it will be skipped at the next iteration.
        /// Map the values of guess and when it's equal to the value of masterCode copy at the same index, remove the value from masterCode copy and add .exact to `backwardsExactMatches`
        /// Else return `.nomatch`
        let backwardsExactMatches =  pegs.indices.reversed().map { index in
            if pegs[index] == "" {
                return Match.missing
            } else if pegsToMatch.count > index, pegsToMatch[index] == pegs[index] {
                pegsToMatch.remove(at:index)
                return .exact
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

//    mutating func randomize(length: Int) {
////        pegs = Array(repeating: "", count: length)
////        word = words.random(length: length) ?? "none"
////        pegs = Array(word).map { String($0) }
//        if words.count > 0 {
//            if let word = words.randomBetter(length: length) {
//                pegs = word.map { String($0) }
//            }
//        }
//    }

//    /// Select randomly some number of elements from `pegChoices` and insert it into `pegs` otherwise insert some number of Code.missing
//    mutating func randomize(length: Int) {
//        let word = words.random(length: length) ?? "none"
//        pegs = Array(word).map { String($0) }
//        
//    }
    
//    mutating func randomize(from pegChoices: [String], numberOfPegs count: Int) {
//        pegs = Array(repeating: Code.missingPeg, count: count)
//        
//        
//        /// ??? Why "where index < count"
//        for index in pegChoices.indices where index < count {
//            pegs[index] = pegChoices.randomElement() ?? Code.missingPeg
//        }
//    }


}
enum Match: String {
    case nomatch
    case inexact
    case exact
    case missing
}



