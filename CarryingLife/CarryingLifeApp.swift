//
//  CarryingLifeApp.swift
//  CarryingLife
//
//  Created by mac on 8/30/25.
//

import SwiftUI

@main
struct CarryingLifeApp: App {
    @State private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            MainTabView(appState: appState)
        }
    }
}
