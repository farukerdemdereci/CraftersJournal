//
//  MainTabView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 4.09.2026.
//

import SwiftUI

enum MainTab: Hashable {
    case opportunities
    case craft
    case settings
}

@MainActor
struct MainTabView: View {

    // MARK: - Dependencies

    private let itemListService: ItemListServiceProtocol
    private let marketDataRepository: CraftItemMarketDataRepositoryProtocol
    private let opportunityCacheService: OpportunityCacheServiceProtocol

    // MARK: - Properties

    let selectedServer: AlbionServer
    let onServerChange: (AlbionServer) -> Void

    @Binding var selectedTab: MainTab // State ile tanimladigim şeye binding ile erisebilirim.

    // MARK: - State

    @State private var opportunitiesViewModel: OpportunitiesViewModel
    @State private var craftItemListViewModel: CraftItemListViewModel

    // MARK: - Init

    init(
        selectedServer: AlbionServer,
        selectedTab: Binding<MainTab>,
        onServerChange: @escaping (AlbionServer) -> Void,
        itemListService: ItemListServiceProtocol,
        marketDataRepository: CraftItemMarketDataRepositoryProtocol,
        opportunityCacheService: OpportunityCacheServiceProtocol,
        opportunityRepository: OpportunityRepositoryProtocol,
        dailyProductionBonusService: DailyProductionBonusServiceProtocol
    ) {
        self.selectedServer = selectedServer
        self._selectedTab = selectedTab
        self.onServerChange = onServerChange

        self.itemListService = itemListService
        self.marketDataRepository = marketDataRepository
        self.opportunityCacheService = opportunityCacheService

        _opportunitiesViewModel = State(
            initialValue: OpportunitiesViewModel(
                server: selectedServer,
                itemListService: itemListService,
                opportunityRepository: opportunityRepository,
                dailyProductionBonusService: dailyProductionBonusService
            )
        )

        _craftItemListViewModel = State(
            initialValue: CraftItemListViewModel(
                itemListService: itemListService
            )
        )
    }

    // MARK: - Body

    var body: some View {
        TabView(selection: $selectedTab) {
            OpportunitiesView(
                itemListService: itemListService,
                marketDataRepository: marketDataRepository,
                opportunityCacheService: opportunityCacheService,
                viewModel: opportunitiesViewModel,
                selectedServer: selectedServer,
                onServerChange: onServerChange
            )
            .tabItem {
                Label("Fırsatlar", systemImage: "chart.line.uptrend.xyaxis")
            }
            .tag(MainTab.opportunities)

            CraftItemListView(
                itemListService: itemListService,
                marketDataRepository: marketDataRepository,
                opportunityCacheService: opportunityCacheService,
                viewModel: craftItemListViewModel,
                selectedServer: selectedServer
            )
            .tabItem {
                Label("Craft", systemImage: "hammer")
            }
            .tag(MainTab.craft)

            SettingsView(
                selectedServer: selectedServer,
                onServerChange: onServerChange
            )
            .tabItem {
                Label("Settings", systemImage: "gearshape")
            }
            .tag(MainTab.settings)
        }
    }
}
