//
//  CodeView.swift
//  CodeBreaker
//
//  Created by CS193p Instructor on 4/16/25.
//

/// Animation has no effect when there is nothing on the screen yet (you need transition)

import SwiftUI

/// `AncillaryView` is a generic placeholder required to conform to View protocol
/// Makes CodeView highly customizable and reusable
struct CodeView<AncillaryView>: View where AncillaryView: View {
    // MARK: Data In
    let code: Code
    
    // MARK: Data Shared with Me
    @Binding var selection: Int
    
    /// Represents the view at the right side of master, guess or attempt code.
    /// It can be either en empty view, either a guess button or matchmarkers
    ///
    /// `@ViewBuilder` allows me to
    /// - open curly braces and add conditions
    /// - construct views using a declarative syntax, similar to how you write SwiftUI views in general.
    /// - lets you pass multiple child views (or even conditional views) as a single argument to a function or initializer.
    ///
    /// A `@ViewBuilder` can only be a function

    @ViewBuilder let ancillaryView: () -> AncillaryView
    
    // MARK: Data owned by Me
    ///Links different view with same ID, here the gray shape
    @Namespace private var selectionNamespace
    
    init(
        code: Code,
        /// means nothing selected
        selection: Binding<Int> = .constant(-1),
        /// `@escaping` stores the closure into a variable and used later
        @ViewBuilder ancillaryView: @escaping () -> AncillaryView = { EmptyView() }
    ) {
        self.code = code
        self._selection = selection
        self.ancillaryView = ancillaryView
    }
    
    // MARK: - Body
    
    var body: some View {
        HStack {
            ForEach(code.pegs.indices, id: \.self) { index in
                PegView(peg: code.pegs[index])
                    .padding(Selection.border)
                    .background {
                        /// Group allows to put what you want in a container
                        Group {
                            /// Show gray color if index is equal to selection and if kind is guess
                            if selection == index, code.kind == .guess {
                                Selection.shape
                                    .foregroundStyle(Selection.color)
                                /// Makes it so the animation is smooth between pegs.
                                    .matchedGeometryEffect(id: "selection", in: selectionNamespace)
                            }
                        }
                        .animation(.selection, value: selection)
                    }
                    .overlay { // hidden code obscuring
                        /// If code.isHidden foregroundStyle color is turned gray.
                        Selection.shape
                            .foregroundStyle(code.isHidden ? Color.gray : .clear)
                            .transaction { transaction in
                                if code.isHidden {
                                    transaction.animation = nil                                }
                            }
                    }
                    /// Update selection when user select a guess peg
                    .onTapGesture {
                        if code.kind == .guess {
                            selection = index
                        }
                    }
            }
            
            /// Last space on the horizontal view
            Color.clear.aspectRatio(1, contentMode: .fit)
                .overlay {
                    /// Call ancillaryView
                    ancillaryView()
                }
        }
    }
}

/// `Selection` is used only in this file
/// Gather parameters for selection
/// "Constants place"
/// No need to create an instance thanks to static keyword.
fileprivate struct Selection {
    static let border: CGFloat = 5
    static let cornerRadius: CGFloat = 10
    static let color: Color = Color.gray(0.85)
    static let shape = RoundedRectangle(cornerRadius: cornerRadius)
}

//#Preview {
//    CodeView()
//}
