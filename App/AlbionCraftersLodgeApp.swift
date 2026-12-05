//
//  AlbionCraftersLodgeApp.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.08.2026.
//

import SwiftUI

@main
struct AlbionCraftersLodgeApp: App {

    // MARK: - Dependencies

    private let itemListService = ItemListService()
    private let marketDataRepository = CraftItemMarketDataRepository()
    private let dailyProductionBonusService = SupabaseDailyProductionBonusService()

    private let opportunityCacheService: OpportunityCacheService
    private let opportunityRepository: OpportunityRepository

    // MARK: - State

    @State private var selectedServer = ServerPreferences.shared.selectedServer()
    @State private var selectedTab: MainTab = .opportunities

    @AppStorage("selectedLanguage")
    private var selectedLanguage = AppLanguage.system.rawValue

    // MARK: - Init

    init() {
        let cacheService = OpportunityCacheService()

        self.opportunityCacheService = cacheService

        self.opportunityRepository = OpportunityRepository(
            service: SupabaseOpportunityService(),
            cacheService: cacheService
        )
    }

    // MARK: - Computed Properties

    private var appLanguage: AppLanguage {
        AppLanguage(rawValue: selectedLanguage) ?? .system
    }

    // MARK: - Body

    var body: some Scene {
        WindowGroup {
            Group {
                if let selectedServer {
                    MainTabView(
                        selectedServer: selectedServer,
                        selectedTab: $selectedTab,
                        onServerChange: { server in
                            changeServer(server)
                        },
                        itemListService: itemListService,
                        marketDataRepository: marketDataRepository,
                        opportunityCacheService: opportunityCacheService,
                        opportunityRepository: opportunityRepository,
                        dailyProductionBonusService: dailyProductionBonusService
                    )
                    .id(selectedServer.rawValue)
                } else {
                    ServerSelectionView { server in
                        changeServer(server)
                    }
                }
            }
            .environment(\.locale, appLanguage.locale)
        }
    }

    // MARK: - Private Methods

    private func changeServer(_ server: AlbionServer) {
        ServerPreferences.shared.save(server: server)
        selectedServer = server
    }
}
