//
//  GameList.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 03/03/2026.
//

import SwiftUI
import SwiftData

struct GameList: View {
    // MARK: Data In
    @Environment(\.modelContext) var modelContext
    
    // MARK: Data Shared with Me
    /// Data owned by me with @State becomes data shared with me with @Query, from database

    @Binding var selection: CodeBreaker?
    /// Fetches model objects and keep the array updated as database changes. @Query is a SwifData property wrapper
    /// Get all the games from the database, sorted by name, with an order A-Z
    /// It's read-only
    @Query(sort: \CodeBreaker.name, order: .forward) private var games: [CodeBreaker] = []
    
    // MARK: Data Owned by Me
    /// I'm not always adding a game so it could be nil
    @State private var gameToAdd: CodeBreaker?
    
    /// The only way to customize the query is in the init of a view
    init(sortBy: SortOption = .name, nameContains search: String = "", selection: Binding<CodeBreaker?>) {
        /// Correspond to the selected game by the user - the incoming Cinding<CodeBreaker?> to this this view's @Binding property wrapper.
        /// `_selection`is  the actual binding struct `Binding<CodeBreaker?>`and `selection` is the thing the binding struct is binding to

        _selection = selection
        let lowercaseSearch = search.lowercased()
        let capitalizedSearch = search.capitalized
        let completedOnly = sortBy == .completed
        /// Narrowing the list based on the search field
        let predicate = #Predicate<CodeBreaker> { game in
            /// Completion filter: if `completedOnly` is false, allow all games. If `completedOnly` is true, only allow `game.isOver`
            (!completedOnly || game.isOver) &&
            /// Search filter: if no search text, allow all names, otherwise only allow names that contains search text.
            (search.isEmpty || game.name.contains(lowercaseSearch) || game.name.contains(capitalizedSearch))
        }
        
        switch sortBy {
        /// Configure the query that will fetch all `CodeBreaker` records matching the predicate and sorte by the name property.
        /// `_games` is the wrapper (Query​<​Code​Breaker>).
        case .name: _games = Query(filter: predicate, sort: \CodeBreaker.name)
        case .recent, .completed: _games = Query(filter: predicate, sort: \CodeBreaker.lastAttemptDate, order: .reverse)
        }
    }
    enum SortOption: CaseIterable {
        case name
        case recent
        case completed
        
        /// Convert `SortOption` to a string title value.

        var title: String {
            switch self {
            case .name: "Sort by Name"
            case .recent: "Recent"
            case .completed: "Completed"
            }
        }
    }
    
    var body: some View {
        List(selection: $selection) {
            ForEach(games/*.sorted {$0.lastModified > $1.lastModified}*/) { game in
                
                /// It defines a tappable item that, when selected, navigates to a detail view associated with the provided value.
                NavigationLink(value: game) {
                    GameSummary(game: game)
                }
                /// Options that appear on long press
                .contextMenu {
                    editButton(for: game) // editing a game
                    deleteButton(for: game)
                }
                /// Swipe right to edit, swipe left to delete
                .swipeActions(edge: .leading) {
                    /// Change color of edit button to blue.
                    editButton(for: game).tint(.accentColor)
                }
            }
            .onDelete { offsets in
                for offset in offsets {
                    modelContext.delete(games[offset])
                }
            }
        }
        /// If the selected game no longer exist, set selection to nil
        .onChange(of: games) {
            if let selection, !games.contains(selection) {
                self.selection = nil
            }
            
            //            if let unwrappedSelection = selection, !games.contains(unwrappedSelection) {
            //                selection = nil
            //            }
            
            //            if let unwrappedSelection = selection {
            //                if !games.contains(unwrappedSelection) {
            //                    selection = nil
            //                }
            //            }
        }
        /// Removes from List
        /// - Background colors or textures.
        /// - Separators between rows (on some platforms).
        /// - Grouped or inset styling (e.g., rounded corners or margins).
        .listStyle(.plain)
        .toolbar {
            addButton
            if !games.isEmpty {
                EditButton() // Editing the list of game
            }
        }
        .onAppear {
            print("GameList appeared. games.count =", games.count)
        }
    }
    
    func editButton(for game: CodeBreaker) -> some View {
        Button("Edit", systemImage: "pencil") {
            gameToAdd = game
        }
    }
    
    func deleteButton(for game: CodeBreaker) -> some View {
        Button("Delete", systemImage: "minus.circle", role: .destructive) {
            withAnimation {
                modelContext.delete(game)
            }
        }
    }
    
    var showSettings: Binding<Bool> {
        Binding<Bool>(get: {
            gameToAdd != nil
        }, set: { newValue in
            if !newValue {
                gameToAdd = nil
            }
        })
    }
    
    @ViewBuilder
    var settings: some View {
        /// If gameToAdd is not nil
        /// Try to put that under sheet and remove if!games.contains....
//        if let gameToAdd {
//            Settings(game: gameToAdd/*, code: $codeInitial*/) {
//                if !games.contains(where: { $0.id == gameToAdd.id }) {
//                    games.insert(gameToAdd, at: 0)
//                }
//            }
//        }
        if let gameToAdd {
            let copyOfGameToAdd = CodeBreaker(name: "")
            Settings(game: copyOfGameToAdd) {
                if games.contains(gameToAdd) {
                    modelContext.delete(gameToAdd)
                }
                modelContext.insert(copyOfGameToAdd)
            }
        }
    }
    
    var addButton: some View {
        Button("Add Game", systemImage: "plus") {
            gameToAdd = CodeBreaker()
            /// Sheets are always animated
        }
        .sheet(isPresented: showSettings) {
            //Settings(game: CodeBreaker())
            settings
        }
    }
}

#Preview(traits: .swiftData) {
    @Previewable @State var selection: CodeBreaker?
    NavigationStack {
        GameList(selection: $selection)
   }
}
