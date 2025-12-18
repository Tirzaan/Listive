//
//  NewListView.swift
//  Listive
//
//  Created by Tirzaan on 12/16/25.
//

import SwiftUI

struct NewListView: View {
    @State private var newListName: String = ""
    
    var body: some View {
        NavigationStack {
            TextField(text: $newListName) {
                Text(" List Name")
                    .font(.title)
                    .foregroundStyle(.black.opacity(0.7))
            }
            .frame(height: 55)
            .font(.title)
            .background(
                Color.blue
                    .Rounded(15)
            )
            .padding()
            .frame(maxHeight: .infinity, alignment: .top)
        }
    }
}

#Preview {
    NewListView()
}
