//
//  GameList.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 25/02/2026.
//

import SwiftUI
import SwiftData

/// Sidebar - List of the games
struct GameList: View {
    //MARK: Data In
    /// Allows the view to read/write the database
    @Environment(\.modelContext) var modelContext
    
    // MARK: Data Shared with Me
    @Binding var selection: CodeBreaker?
    /// Fetches model objects and keep the array updated as database changes. @Query is a SwifData property wrapper
    @Query private var games: [CodeBreaker]
    
    // MARK: Data Owned by Me
    /// I'm not always adding a game so it could be nil.
    @State private var gameToEdit: CodeBreaker?
    
    init(sortBy: SortOption = .name, nameContains search: String = "", selection: Binding<CodeBreaker?>) {
        /// Correspond to the selected game by the user - the incoming Cinding<CodeBreaker?> to this this view's @Binding property wrapper.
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
    
    
    var summarySize: GameSummary.Size {
        /// As you pinch, the list items scale smoothly, when release, the dynamic factor resets to 1.0 and the static size "snaps" to the nearest size tier.
        staticSummarySize * dynamicSummarySizeMagnification
    }
    
    /// Implement pintch-to-resize effect.
    /// `staticSummarySize` starts at .large, gets updated to the next larger or smaller size.
    @State private var staticSummarySize: GameSummary.Size = .large
    /// Scale factor starting at 1.0
    @State private var dynamicSummarySizeMagnification: CGFloat = 1.0
    
    
    // MARK: - Body
    
    var body: some View {
        List(selection: $selection) {
            ForEach(games) { game in
                
                /// It defines a tappable item that, when selected, navigates to a detail view associated with the provided value.
                NavigationLink(value: game) {
                    /// Item information visible in the list
                    GameSummary(game: game, size: summarySize)
                }
                /// Long-click  - window appear with edit and delete
                .contextMenu {
                    editButton(for: game) // editing a game
                    deleteButton(for: game)
                }
                .swipeActions(edge: .leading) {
                    editButton(for: game).tint(.accentColor)
                }
            }
            .onDelete { offsets in
                for offset in offsets {
                    modelContext.delete(games[offset])
                }
            }
        }
        /// Attaches a custom gesture to the List
        .gesture(summarySizeMagnifier)
        /// Detects if games changed.
        .onChange(of: games) {
            if let selection, !games.contains(selection) {
                /// Check if game still exist, if not, set selection to nil.
                self.selection = nil
            }
        }
        /// Removes from List
        /// - Background colors or textures.
        /// - Separators between rows (on some platforms).
        /// - Grouped or inset styling (e.g., rounded corners or margins).
        .listStyle(.plain)
        .toolbar {
            addButton
            EditButton() // Editing the list of game
        }
        .task { await addSampleGames() }
    }
    
    var summarySizeMagnifier: some Gesture {
        /// Tracks two-finger pinch
        MagnifyGesture()
        /// Runs continuously as the pinch changes. It updates `dynamic​Summary​Size​Magnification` with the live scale factor `value​.magnification`, so the UI scales in real time.
            .onChanged { value in
                dynamicSummarySizeMagnification = value.magnification
            }
        /// Runs once when the pinch finishes. It commits the new size by updating `static​Summary​Size` using the final magnification, then resets dynamic​Summary​Size​Magnification back to 1.0 so the next gesture starts from neutral.
            .onEnded { value in
                staticSummarySize = staticSummarySize * value.magnification
                dynamicSummarySizeMagnification = 1.0
            }
    }
    
    /// Takes game where swipe button has been clicked
    /// Add game to the variable `gameToEdit`
    func editButton(for game: CodeBreaker) -> some View {
        Button("Edit", systemImage: "pencil") {
            gameToEdit = game
        }
    }
    
    @ViewBuilder
    var gameEditor: some View {
        /// If gameToEdit is not nil
        if let gameToEdit {
            /// Make a copy of game to edit coming from the array of games.
            let copyOfGameToEdit = CodeBreaker(name: gameToEdit.name, pegChoices: gameToEdit.pegChoices)
            
            GameEditor(game: copyOfGameToEdit) {
                /// If `games` contains `gameToEdit` delete `gameToEdit` from the database
                if games.contains(gameToEdit) {
                    modelContext.delete(gameToEdit)
                }
                /// ...then inserts `copyOfGamteToEdit`  from the database
                modelContext.insert(copyOfGameToEdit)
            }
        }
    }
    
    /// We are binding the `showGameEditor` to `gameToEdit`
    var showGameEditor: Binding<Bool> {
        /// If `showGameEditor`  is true and a game is selected to edit, sheet shown.
        Binding<Bool>(get: {
            gameToEdit != nil
            /// When `showGameEditor is false`, sheet dismissed, gameToEdit is set to nil
        }, set: { newValue in
            if !newValue {
                gameToEdit = nil
            }
        })
    }
    
    var addButton: some View {
        Button("Add Game", systemImage: "plus") {
            gameToEdit = CodeBreaker(name: "Untitled", pegChoices: [.red, .blue])
            /// Sheets are always animated
        }
        .sheet(isPresented: showGameEditor) {
            gameEditor
        }
    }
    
    func deleteButton(for game: CodeBreaker) -> some View {
        Button("Delete", systemImage: "minus.circle", role: .destructive) {
            withAnimation {
                modelContext.delete(game)
            }
        }
    }
    
    func addSampleGames() async {
        /// Fetch all CodeBreaker models with no filter or sort and count existing games.
        let fetchDescriptor = FetchDescriptor<CodeBreaker>()
        /// If count is 0 loops through `sampleGameURLs`
        if let results = try? modelContext.fetchCount(fetchDescriptor), results == 0 {
            /// Takes URLs from `sampleGameURLs` to load sample game data from bundled JSON files
            for url in sampleGameURLs {
                do {
                    /// Download JSON
                    let (json, _) = try await URLSession.shared.data(from: url)
                    /// Decode it
                    let game = try JSONDecoder().decode(CodeBreaker.self, from: json)
                    /// Insert it to SwiftData
                    modelContext.insert(game)
                    print("loaded sample game from \(url)")
                } catch {
                    print("couldn't load sample game from json file at \(url): \(error.localizedDescription)")
                }
            }
        }
    }
    
    var sampleGameURLs: [URL] {
        /// Gives an array of file paths, as String, for all JSON files in the main app bundle.
        Bundle.main.paths(forResourcesOfType: "json", inDirectory: nil)
        /// Converts each path string into a URL pointing to that file
            .map { URL(fileURLWithPath: $0) }
    }
    
}

///  This adds a custom * operator to Game​Summary​.​Size so you can “scale” the size using a CGFloat (the magnification from a pinch gesture).
/// • If the magnification is very large (>= 2​.0), it jumps two steps bigger.
/// • If it’s moderately large (>= 1​.5), it jumps one step bigger.
/// • If it’s very small (<= 0​.35), it jumps two steps smaller.
/// • If it’s somewhat small (<= 0​.5), it jumps one step smaller.
/// • Otherwise, it stays the same size.

///This is used in Game​List when the magnify gesture ends.
///So the pinch gesture snaps to discrete size tiers (compact, regular, large) instead of leaving you with arbitrary scale values.
extension GameSummary.Size {
    static func *(lhs: Self, rhs: CGFloat) -> Self {
        switch rhs {
        case 2.0...: lhs.larger.larger
        case 1.5...: lhs.larger
        case ...0.35: lhs.smaller.smaller
        case ...0.5: lhs.smaller
        default: lhs
        }
    }
}

#Preview(traits: .swiftData) {
    @Previewable @State var selection: CodeBreaker?
    NavigationStack {
        GameList(selection: $selection)
    }
}
