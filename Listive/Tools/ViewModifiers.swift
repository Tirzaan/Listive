//
//  ViewModifiers.swift
//  Listive
//
//  Created by Tirzaan on 12/15/25.
//

import SwiftUI

extension View {
    func Rounded(_ cornerRadius: CGFloat) -> some View {
        modifier(RoundedViewModifier(cornerRadius: cornerRadius))
    }
}

struct RoundedViewModifier: ViewModifier {
    let cornerRadius: CGFloat
    
    func body(content: Content) -> some View {
        content
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
}
