//
//  AddButton.swift
//  Listive
//
//  Created by Tirzaan on 12/15/25.
//

import SwiftUI
import SwiftfulUI

struct AddButton: View {
    var action: (() -> ())? = nil
    
    var body: some View {
        Circle()
            .frame(width: 50, height: 50)
            .overlay(alignment: .center) {
                Image(systemName: "plus")
                    .foregroundStyle(.white)
                    .font(.title)
                    .fontWeight(.bold)
            }
            .glassEffect()
            .foregroundStyle(.blue)
//            .padding(20)
//            .padding(.top,30)
            .shadow(radius: 10)
            .asButton(.press) {
                action?()
            }
    }
}

#Preview {
    AddButton()
}
