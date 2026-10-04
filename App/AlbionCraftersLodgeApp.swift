//
//  AlbionCraftersLodgeApp.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.08.2026.
//

import SwiftUI

@main
struct AlbionCraftersLodgeApp: App {

    @State private var showSplash = true

    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
    }
}
