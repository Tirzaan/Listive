//
//  ListView.swift
//  Listive
//
//  Created by Tirzaan on 12/16/25.
//

import SwiftUI

struct ListView: View {
    let name: String
    
    var body: some View {
        List {
            Text("Apples")
            Text("Nutella")
            Text("Bread")
            Text("Bannanas")
        }
        .navigationTitle(name)
    }
}

#Preview {
    ListView(name: "Shopping")
}
