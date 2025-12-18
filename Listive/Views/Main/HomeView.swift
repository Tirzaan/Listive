//
//  HomeView.swift
//  Listive
//
//  Created by Tirzaan on 12/15/25.
//

import SwiftUI
import SFSymbols
import SwiftfulUI

struct HomeView: View {
    @State private var path = NavigationPath()
    @State private var showNewListView: Bool = false
    
    var body: some View {
        NavigationStack(path: $path) {
            List {
                ListRow(imageName: "https://fastly.picsum.photos/id/904/600/600.jpg?hmac=Gy4Ftf5yPspHW7WNSGci__gooMjIPjmFZTzzI8wqCaI", title: "Shopping", itemCount: 3, itemsCompleted: 1)
                    .asButton {
                        path.append("Shopping")
                    }
                
                ListRow(imageName: "https://fastly.picsum.photos/id/721/600/600.jpg?hmac=upDMdF3eoHUJ_4alJpah1fvA9oO_mIx2TFnZmwH9zsE", title: "ToDo", itemCount: 1, itemsCompleted: 1)
                    .asButton {
                        path.append("ToDo")
                    }
                
                ListRow(imageName: "https://fastly.picsum.photos/id/122/600/600.jpg?hmac=1oA93YbjYVt96DcJcGQ5PLthzjUsdtrnBQaM0USBozI", title: "Home", itemCount: 16, itemsCompleted: 9)
                    .asButton {
                        path.append("Home")
                    }
                
                ListRow(imageName: "https://fastly.picsum.photos/id/395/600/600.jpg?hmac=8u3zF1QpKB47mek1n5s8uiE96B12cw6H967hGe1fRrE", title: "Christmas", itemCount: 124, itemsCompleted: 0)
                    .asButton {
                        path.append("Christmas")
                    }
            }
            .overlay {
                addListButton
            }
            .sheet(isPresented: $showNewListView, content: {
                NewListView()
            })
            
            .navigationTitle("My Lists")
            .navigationDestination(for: String.self) { value in
                ListView(name: value)
            }
        }
    }
}

// MARK: Subviews
extension HomeView {
    var addListButton: some View {
        Rectangle()
            .fill(.clear)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
            .overlay(alignment: .topTrailing) {
                AddButton {
                    showNewListView = true
                }
                .offset(x: -20, y: -55)
            }
    }
}

#Preview {
    HomeView()
}
