//
//  SettingsSection.swift
//  Listive
//
//  Created by Tirzaan on 12/17/25.
//

import SwiftUI

struct SettingsSection: View {
    var title: String
    var systemName: String
    
    init(_ title: String, systemName: String) {
        self.title = title
        self.systemName = systemName
    }
    
    var body: some View {
        HStack {
            Image(systemName: systemName)
                .frame(width: 25, height: 25)
            Text(title)
                .lineLimit(1)
        }
    }
}

import SFSymbols
#Preview {
    List {
        SettingsSection("Example", systemName: "heart.fill")
        SettingsSection("Secondary Example", systemName: SFSymbol.houseFill)
        SettingsSection("Really Long so it is more than one line Example", systemName: SFSymbol.airplane)
    }
}
