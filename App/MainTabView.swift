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

    private let itemListService: ItemListServiceProtocol
    
    let selectedServer: AlbionServer
    let onServerChange: (AlbionServer) -> Void

    @Binding
    var selectedTab: MainTab


    @State
    private var opportunitiesViewModel:
        OpportunitiesViewModel

    @State
    private var craftItemListViewModel:
        CraftItemListViewModel


    init(
        selectedServer: AlbionServer,
        selectedTab: Binding<MainTab>,
        onServerChange: @escaping (AlbionServer) -> Void,
        itemListService: ItemListServiceProtocol
    ) {

        self.selectedServer =
            selectedServer

        self._selectedTab =
            selectedTab

        self.onServerChange =
            onServerChange

        self.itemListService = itemListService

        _opportunitiesViewModel =
            State(
                initialValue:
                    OpportunitiesViewModel(
                        server:
                            selectedServer,

                        itemListService:
                            itemListService
                    )
            )


        _craftItemListViewModel =
            State(
                initialValue:
                    CraftItemListViewModel(
                        itemListService:
                            itemListService
                    )
            )
    }


    var body: some View {

        TabView(
            selection:
                $selectedTab
        ) {

            OpportunitiesView(
                itemListService: itemListService,
                
                viewModel:
                    opportunitiesViewModel,

                selectedServer:
                    selectedServer,

                onServerChange:
                    onServerChange
            )
            .tabItem {

                Label(
                    "Fırsatlar",
                    systemImage:
                        "chart.line.uptrend.xyaxis"
                )
            }
            .tag(
                MainTab.opportunities
            )


            CraftItemListView(
                itemListService: itemListService, viewModel:
                    craftItemListViewModel,

                selectedServer:
                    selectedServer
            )
            .tabItem {

                Label(
                    "Craft",
                    systemImage:
                        "hammer"
                )
            }
            .tag(
                MainTab.craft
            )


            SettingsView(
                selectedServer:
                    selectedServer,

                onServerChange:
                    onServerChange
            )
            .tabItem {

                Label(
                    "Settings",
                    systemImage:
                        "gearshape"
                )
            }
            .tag(
                MainTab.settings
            )
        }
    }
}
