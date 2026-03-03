//
//  GameChooser.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 25/02/2026.
//

import SwiftUI

/// Split view between `GameList` and `CodeBreakerView`
struct GameChooser: View {
    
    // MARK: Data Owned by Me
    /// Selected game
    @State private var selection: CodeBreaker? = nil
    @State private var sortOption: GameList.SortOption = .name
    @State private var search: String = ""

    // MARK: - Body
    
    var body: some View {
        /// Column is always visible
        NavigationSplitView(columnVisibility: .constant(.all)) {
            /// Change `sortOption` to picked one
            Picker("Sort By", selection: $sortOption.animation(.default)) {
                ForEach(GameList.SortOption.allCases, id: \.self) { option in
                    Text(option.title)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            /// Display GameList
            GameList(sortBy: sortOption, nameContains: search, selection: $selection)
            .navigationTitle("Code Breaker")
            /// Add search field
            .searchable(text: $search)
            .animation(.easeOut, value: search)
        } detail: {
            /// Show the selected game, next to the sidebar
            /// Selection is an optional, unwrap it, if not nil do what follows, else choose a game
            if let selection {
                CodeBreakerView(game: selection)
                    .navigationTitle(selection.name)
                    .navigationBarTitleDisplayMode(.inline)
            } else {
                Text("Choose a game!")
            }
        }
        /// Default sidebar and content area
        .navigationSplitViewStyle(.balanced)
    }
}

#Preview(traits: .swiftData)  {
    GameChooser()
}
