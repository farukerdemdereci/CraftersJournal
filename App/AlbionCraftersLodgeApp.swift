//
//  AlbionCraftersLodgeApp.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.08.2026.
//

import SwiftUI

@main
struct AlbionCraftersLodgeApp: App {

    private let itemListService = ItemListService()
    
    @State
    private var selectedServer =
        ServerPreferences.shared.selectedServer()

    @State
    private var selectedTab:
        MainTab = .opportunities

    @AppStorage("selectedLanguage")
    private var selectedLanguage =
        AppLanguage.system.rawValue


    private var appLanguage: AppLanguage {

        AppLanguage(
            rawValue: selectedLanguage
        ) ?? .system
    }


    var body: some Scene {

        WindowGroup {

            Group {

                if let selectedServer {

                    MainTabView(
                        selectedServer:
                            selectedServer,
                        selectedTab:
                            $selectedTab,
                        onServerChange: { server in

                            ServerPreferences
                                .shared
                                .save(
                                    server: server
                                )

                            self.selectedServer =
                                server
                        }, itemListService: itemListService
                    )
                    .id(
                        selectedServer.rawValue
                    )

                } else {

                    ServerSelectionView { server in

                        ServerPreferences
                            .shared
                            .save(
                                server: server
                            )

                        selectedServer =
                            server
                    }
                }
            }
            .environment(
                \.locale,
                appLanguage.locale
            )
        }
    }
}
