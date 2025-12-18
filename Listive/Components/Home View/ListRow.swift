//
//  ListRow.swift
//  Listive
//
//  Created by Tirzaan on 12/15/25.
//

import SwiftUI
import SwiftfulUI
import SFSymbols

struct ListRow: View {
    var imageName: String = Constants.randomImage
    var title: String = "List Title"
    var itemCount: Int = 10
    var itemsCompleted: Int = 3
    
    var body: some View {
        HStack {
            ImageLoaderView(urlString: imageName)
                .frame(width: 75, height: 75)
                .Rounded(10)
            
            VStack(alignment: .leading) {
                Text(title)
                    .font(.headline)
                
                Text("\(itemCount) Items, \(itemsCompleted) Completed")
                
                let progress: Double = {
                    let total = Double(itemCount)
                    let completed = Double(itemsCompleted)
                    guard total > 0 else { return 0 }
                    return min(max(completed / total, 0), 1)
                }()
                
                CustomProgressBar(
                    selection: progress,
                    range: 0.0...1.0,
                    backgroundColor: .gray.opacity(0.5),
                    foregroundColor: .blue,
                    cornerRadius: 10,
                    height: 10
                )
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Image(systemName: SFSymbol.ellipsis)
                .font(.title)
        }
    }
}

#Preview {
    ListRow()
}
