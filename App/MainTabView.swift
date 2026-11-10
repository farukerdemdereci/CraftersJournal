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
        itemListService: ItemListServiceProtocol = ItemListService()
    ) {

        self.selectedServer =
            selectedServer

        self._selectedTab =
            selectedTab

        self.onServerChange =
            onServerChange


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
                viewModel:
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
