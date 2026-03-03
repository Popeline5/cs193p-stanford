//
//  PegChoicesChooser.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 02/03/2026.
//

import SwiftUI

struct PegChoicesChooser: View {
    // MARK: Data Shared with Me
    @Binding var pegChoices: [Color]
    
    var body: some View {
        List {
            ForEach(pegChoices.indices, id: \.self) { index in
                ColorPicker(
                    selection: $pegChoices[index],
                    /// Only solid color
                    supportsOpacity: false
                ) {
                    /// Item name
                    button("Peg Choice \(index+1)", systemImage: "minus.circle", color: .red) {
                        pegChoices.remove(at: index)
                    }
                }
            }
            /// Add new colored peg to the list
            button("Add Peg", systemImage: "plus.circle", color: .green) {
                pegChoices.append(.green)
            }
        }
    }
    
    /// A framework for the button
    /// Makes the delete button red for delete and green for adding
    func button(
        /// _ means no external name
        _ title: String,
        systemImage: String,
        color: Color? = nil,
        action: @escaping () -> Void
    ) -> some View {
        
        HStack {
            Button {
                /// Animate when add or delete
                withAnimation {
                    action()
                }
            } label: {
                Image(systemName: systemImage).tint(color)
            }
            Text(title)
        }
    }
}

#Preview{
    @Previewable @State var pegChoices: [Color] = [.green, .orange]
    PegChoicesChooser(pegChoices: $pegChoices)
        .onChange(of: pegChoices) {
            print("pegChoices = \(pegChoices)")
        }
}
