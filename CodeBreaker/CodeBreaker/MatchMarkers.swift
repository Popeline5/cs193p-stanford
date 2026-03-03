//
//  MatchMarkers.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 26/01/2026.
//

import SwiftUI

enum Match {
    case nomatch
    case inexact
    case exact
}

/// Creates a view of matchmarkers
struct MatchMarkers: View {
    //MARK: Data In
    
    ///We do not have default value so let is enough to set matches
    let matches: [Match]
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            VStack {
                matchMarker(peg: 0)
                matchMarker(peg: 1)
            }
            VStack {
                matchMarker(peg: 2)
                matchMarker(peg: 3)
                
            }
            if matches.count > 4 {
                VStack {
                    matchMarker(peg: 4)
                    matchMarker(peg: 5)
                }
            }
        }
    }
    
    /// Takes marker position, `peg`, and return circle filled or stroked
    func matchMarker(peg: Int) -> some View {
        let exactCount: Int = matches.count { $0 == .exact }
        /// Can be .exact and .inexact, it adds stroke to .exact and .inexact
        let foundCount: Int = matches.count { $0 != .nomatch }
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2).aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    
    VStack {
        HStack {
            let peg = 6
            ForEach(1...peg, id: \.self) { index in
                Circle()
            }
            MatchMarkers(matches: [.exact, .exact, .exact, .nomatch, .inexact, .inexact])
        }
        HStack {
            let peg = 3
            ForEach(1...peg, id: \.self) { index in
                Circle()
            }
            MatchMarkers(matches: [.exact, .inexact, .nomatch, .exact])
        }
        
        HStack {
            let peg = 4
            ForEach(1...peg, id: \.self) { index in
                Circle()
            }
            MatchMarkers(matches: [.inexact, .inexact, .nomatch, .exact, .inexact])
        }
        HStack {
            let peg = 5
            ForEach(1...peg, id: \.self) { index in
                Circle()
            }
            MatchMarkers(matches: [.nomatch, .inexact, .nomatch, .exact, .inexact, .exact])
        }
    }
}
