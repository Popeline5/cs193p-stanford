//
//  PegView.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 10/02/2026.
//

import SwiftUI

// A view of a single peg
struct PegView: View {
    // MARK: Data In
    let peg: Peg
    let pegType: PegType

    // MARK: - Body
    
    let pegShape = RoundedRectangle(cornerRadius: 10)
    
    var body: some View {
        if pegType == .emojis {
            pegShape
                .strokeBorder(peg == Code.missingPeg ? Color.gray : Color.clear)
                .aspectRatio(1, contentMode: .fit)
                .background(
                    Text(peg == Code.missingPeg ? "" : peg)
                        .font(.system(size: 50))  // Use fixed reasonable size
                        .minimumScaleFactor(0.1)
                )
                .contentShape(Rectangle())  // Makes entire area tappable
        } else if pegType == .colors {
            pegShape
                .overlay {
                    if peg == Code.missingPeg {
                        RoundedRectangle(cornerRadius: 10)
                            .strokeBorder(Color.gray)
                    }
                }
                .contentShape(Rectangle())
                .aspectRatio(1, contentMode: .fit)
                .foregroundStyle(stringToColor(peg))
        }
    }
    
    /// Convert `colorName` which is of String type into a Color type
    func stringToColor (_ colorName: String) -> Color {
        
        switch colorName {
        case "blue": return .blue
        case "brown": return .brown
        case "cyan": return .cyan
        case "green": return .green
        case "orange": return .orange
        case "purple": return .purple
        case "red": return .red
        case "yellow": return .yellow
        case "missing": return .clear
        default:
            return .clear
        }
    }
}

#Preview {
    PegView(peg: "blue", pegType: .colors)
        .padding()
}
