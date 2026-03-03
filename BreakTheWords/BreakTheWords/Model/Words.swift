//
//  Untitled.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 18/02/2026.
//

import SwiftUI

// Add new environment value with the default value Words.shared
//extension EnvironmentValues {
//    @Entry var words = Words.shared
//}

// View will automatically re-render when any of the classes properties change
@Observable
class Words {
    // Can only be accessed within Words
    private var words = Dictionary<Int, Set<String>>()
    
    // Belongs to Words, not to any instance. There is one copy shared accross everything
//    static let shared =
//        Words(from: URL(string: "https://web.stanford.edu/class/cs193p/common.words"))
    
    static let shared = Words(from: Bundle.main.url(forResource: "words", withExtension: "txt"))

    // Download once privatelly
//    private init(from url: URL? = nil) {
//        Task {
//            var _words = [Int:Set<String>]()
//            if let url {
//                do {
//                    for try await word in url.lines {
//                        _words[word.count, default: Set<String>()].insert(word.uppercased())
//                    }
//                } catch {
//                    print("Words could not load words from \(url): \(error)")
//                }
//            }
//            words = _words
//            if count > 0 {
//                print("Words loaded \(count) words from \(url?.absoluteString ?? "nil")")
//            }
//        }
//    }
    
    private init(from url: URL? = nil) {
        var _words = [Int:Set<String>]()
        if let url {
            do {
                let contents = try String(contentsOf: url, encoding: .utf8)
                let lines = contents.split(whereSeparator: \.isNewline).map { String($0).trimmingCharacters(in: .whitespacesAndNewlines) }
                for word in lines where !word.isEmpty {
                    _words[word.count, default: Set<String>()].insert(word.uppercased())
                }
            } catch {
                print("Words could not load words from \(url): \(error)")
            }
        }
        words = _words
        if count > 0 {
            print("Words loaded \(count) words from \(url?.absoluteString ?? "nil")")
        }
    }
    
    // Count each elements of a set and add it to the next one.
    // Initial value starts at 0
    var count: Int {
        words.values.reduce(0) { $0 + $1.count }
    }
    
    // Check if `words` is containing a word
    func contains(_ word: String) -> Bool {
        words[word.count]?.contains(word.uppercased()) == true
    }
    
    // Return a word based on a chosen word length
//    func random(length: Int) -> String? {
//        let word = words[length]?.randomElement()
//        if word == nil {
//            print("Words could not find a random word of length \(length)")
//        }
//        return word
//    }
    
    func random(length: Int) -> String {
        if let word = words[length]?.randomElement() {
            return word
        } else {
            return "NONE"
        }
//        assertionFailure("Words: No words available for \(length)")
//        fatalError("Words: Missing word for required length \(length)")
    }
    
//    func randomBetter(length: Int) -> String {
//        if let word = words[length]?.randomElement() {
//            return word
//        }
//        else {
//            print("Words could not find a random word of length \(length)")
//            //return nil
//        }
//    }
    
//    func randomBetterWithoutNil(length: Int) -> String {
//        let word = words[length].randomElement()
//        return word
//    }
    

}

//Check if it's a real English word
extension UITextChecker {
    func isAWord(_ word: String) -> Bool {
        rangeOfMisspelledWord(
            in: word,
            range: NSRange(location: 0, length: word.utf16.count),
            startingAt: 0,
            wrap: false,
            language: "en_US"
        ).location == NSNotFound
    }
}
