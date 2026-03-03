//
//  UIExtension.swift
//  CodeBreaker
//
//  Created by Pauline de Mortain on 23/02/2026.
//

import SwiftUI

///  It combines two existing modifiers into one convenient wrapper.
///  It makes text automatically scale down to fit its container, between a minimum and maximum font size.
extension View {
    func flexibleSystemFont(minimum: CGFloat = 8, maximum: CGFloat = 80) -> some View {
        self
            .font(.system(size: maximum))
            .minimumScaleFactor(minimum/maximum)
    }
}

/// Animation set to bouncy for all
/// Change duration if you need to see more clearly

extension Animation {
    static let codeBreaker = Animation.bouncy
    static let guess = Animation.codeBreaker
    static let restart = Animation.codeBreaker
    static let selection = Animation.codeBreaker
    
}

extension AnyTransition {
    /// Slide vertically by 200 points.
    static let pegChooser = AnyTransition.offset(x: 0, y: 200)
    static func attempt(_ isOver: Bool) -> AnyTransition {
        /// Asymmetric is a different animation when appearing and disapearing.
        AnyTransition.asymmetric(
            /// When appears, and is over fades in.
            /// When is not over, slides in from the top.
            insertion: isOver ? .opacity : .move(edge: .top),
            /// When disappears, slide out to the right
            removal: .move(edge: .trailing))
    }
}

/// Shorthand for generating grays on a scale from black to white without having to write Color(hue:saturation:brightness:) every time.
extension Color {
    static func gray(_ brightness: CGFloat) -> Color {
        return Color(hue: 148/360, saturation: 0, brightness: brightness)
    }
}
