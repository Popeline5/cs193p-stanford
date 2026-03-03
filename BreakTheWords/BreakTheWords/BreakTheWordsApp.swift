//
//  BreakTheWordsApp.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 18/02/2026.
//

import SwiftUI
import SwiftData

@main
struct BreakTheWordsApp: App {
    var body: some Scene {
        WindowGroup {
            GameChooser()
                .modelContainer(for: CodeBreaker.self)
        }
    }
}
