//
//  CodeView.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 21/02/2026.
//

import SwiftUI

/// A view of code view
struct CodeView: View {
    //MARK: Data In
    let code: Code
    let game: CodeBreaker
    let geometryReaderOn: Bool

    // MARK: Data Owned by the View
    @Binding var selection: Int
    ///Links different view with same ID, here the gray shape
    @Namespace private var selectionNamespace
    @Namespace private var curtainNamespace
    
    //MARK: - Body
    
    var body: some View {
        ForEach(code.pegs.indices, id: \.self) { index in
            PegView(peg: code.pegs[index], geometryReaderOn: geometryReaderOn)
                .padding(Selection.border)
                .background {
                    /// Show gray color if index is equal to selection and if kind is guess
                    Group {
                        if selection == index, code.kind == .guess {
                            Selection.shape
                                .foregroundStyle(Selection.color)
                            /// Sees gray shape as the same element instead of one by one
                                .matchedGeometryEffect(id: "selection", in: selectionNamespace)
                        }
                    }
                    .animation(.spring, value: selection)
                    if let matches = code.matches, /*game.pegMatchingChoice*/ game.pegMatchingChoiceRawValue == "trafficLight" {
                        markerViewTrafficLight(for: matches[index])
                    }
                }
                .overlay(alignment: .bottomTrailing) {
                    if let matches = code.matches, /*game.pegMatchingChoice*/ game.pegMatchingChoiceRawValue == "emoji" {
                        markerViewEmoji(for: matches[index])
                            //.aspectRatio(1/4, contentMode: .fill)
                            .offset(x: 10, y: 10)
                            .padding(20)
                    }
                }
            /// If code.isHidden = true (in case of being masterCode)  foregroundStyle color is turned gray.
                .overlay {
                    Selection.shape.foregroundStyle(code.isHidden ? .cherry : .clear)
                }
            /// Update selection when user select a guess peg
                .onTapGesture {
                    if code.kind == .guess {
                        //game.changeGuessPeg(at: index)
                        selection = index
                    }
                }
        }
    }
    @ViewBuilder
    private func markerViewTrafficLight(for match: Match) -> some View {
        switch match {
        case .nomatch:
            Selection.shape.foregroundStyle(.red)
        case .inexact:
            Selection.shape.foregroundStyle(.orange)
        case .exact:
            Selection.shape.foregroundStyle(.green)
        case .missing:
            Selection.shape
                .foregroundStyle(.clear)
                .overlay {
                    Text("?")
                        .font(.system(size: 50))
                        .minimumScaleFactor(0.1)
                }
        }
    }
    
    @ViewBuilder
    private func markerViewEmoji(for match: Match) -> some View {
        switch match {
        case .nomatch:
            Text("❌")
                .font(.system(.caption))
                //.minimumScaleFactor(0.3)
                //.padding(2)
//                .font(.system(.title))
//                .minimumScaleFactor(0.4)
//                .padding(4)
        case .inexact:
            Text("🔄")
                .font(.system(.caption))
                //.minimumScaleFactor(0.3)
                //.padding(2)
//                .font(.system(.title))
//                .minimumScaleFactor(0.3)
//                .padding(4)
        case .exact:
            Text("✅")
                .font(.system(.caption))
                //.minimumScaleFactor(0.3)
                //.padding(2)
//                .font(.system(.title))
//                .minimumScaleFactor(0.3)
//                .padding(4)
        case .missing:
            Text("")
                .font(.system(.caption))
                //.minimumScaleFactor(0.3)
                //.padding(2)
//                .font(.system(.title))
//                .minimumScaleFactor(0.3)
//                .padding(4)
        }
    }
}

/// Gather parameters for selection
/// "Constants place"
/// No need to create an instance thanks to static keyword.
fileprivate  struct Selection {
    static let border: CGFloat = 5
    static let cornerRadius: CGFloat = 10
    static let color: Color = Color(white: 0.85)
    static let shape = RoundedRectangle(cornerRadius: cornerRadius)
}

//#Preview {
//    CodeView()
//}
