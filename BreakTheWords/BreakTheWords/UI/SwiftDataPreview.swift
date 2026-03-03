//
//  SwiftDataPreview.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 19/03/2026.
//

import SwiftUI
import SwiftData

/// Use protocol `PreviewModifier`
struct SwiftDataPreview: PreviewModifier {
    /// Makes `ModelContainer`
    static func makeSharedContext() async throws -> ModelContainer {
        /// Can fail: database full, errors...
        /// If there is an error my func will throw and go out the func
        let container = try ModelContainer(
            for: CodeBreaker.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        // maybe load up some sample data into container.mainContext
        return container
    }
    
    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}

extension PreviewTrait<Preview.ViewTraits> {
    /// Self is the time I'm in: PreviewTrait<Preview.ViewTraits>
    /// Makes it more readable by creating a sharable var called `swiftData`
    @MainActor static var swiftData: Self = .modifier(SwiftDataPreview())
}
