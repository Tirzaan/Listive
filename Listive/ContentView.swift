//
//  ContentView.swift
//  Listive
//
//  Created by Tirzaan on 12/15/25.
//

import SwiftUI
import SFSymbols
import SwiftfulUI

struct ContentView: View {
    @State private var path = NavigationPath()
    
    var body: some View {
        TabView {
            Tab("home", systemImage: SFSymbol.houseFill) {
                HomeView()
            }
            
            Tab("Meal Plan", systemImage: SFSymbol.calendar) {
                Text("Unknown Destination")
                    .font(.title)
                    .fontWeight(.bold)
            }
            
            Tab("Settings", systemImage: SFSymbol.gear) {
                SettingsView()
            }
        }
        
//        NavigationStack(path: $path) {
//            Text("Home")
//                .asButton {
//                    path.append("HomeView")
//                }
//        }
//        .navigationTitle("Testing")
//        .navigationDestination(for: String.self) { value in
//            if value == "HomeView" {
//                HomeView()
//            }
//        }
    }
}

#Preview {
    ContentView()
}
