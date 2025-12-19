//
//  SettingsView.swift
//  Listive
//
//  Created by Tirzaan on 12/17/25.
//

import SwiftUI
import SFSymbols
import SwiftfulUI

enum SettingsPath: Hashable {
    case Account
    case Language
    case Notifications
    case Appearance
    case Upgrade
}

struct SettingsView: View {
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            List {
                SettingsSection("Account", systemName: SFSymbol.personFill)
                    .asButton {
                        path.append(SettingsPath.Account)
                    }
                
                SettingsSection("Language", systemName: SFSymbol.translate)
                    .asButton {
                        path.append(SettingsPath.Language)
                    }
                
                SettingsSection("Notifications", systemName: SFSymbol.bellFill)
                    .asButton {
                        path.append(SettingsPath.Notifications)
                    }
                
                SettingsSection("Appearance", systemName: SFSymbol.paintpaletteFill)
                    .asButton {
                        path.append(SettingsPath.Appearance)
                    }
                
                SettingsSection("Upgrade", systemName: SFSymbol.wandAndSparkles)
                    .asButton {
                        path.append(SettingsPath.Upgrade)
                    }
            }
            .navigationTitle("Settings")
            .navigationDestination(for: SettingsPath.self) { value in
                switch value {
                case .Account:
                    AccountView()
                    
                case .Language:
                    LanguageView()
                
                case .Notifications:
                    NotificationsView()
                    
                case .Appearance:
                    AppearanceView()
                    
                case .Upgrade:
                    UpgradeView()
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
