//
//  MainTabView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 4.09.2026.
//

import SwiftUI

struct MainTabView: View {

    @State private var craftOpportunitiesViewModel = CraftOpportunitiesViewModel()
    @State private var marketFlipViewModel = MarketFlipViewModel()
    @State private var craftCalculatorEntryViewModel =
        CraftItemListViewModel()

    @State private var flipVariants: [ItemVariant] = []

    private let itemListService: ItemListServiceProtocol

    init(
        itemListService: ItemListServiceProtocol = ItemListService()
    ) {
        self.itemListService = itemListService
    }

    var body: some View {
        TabView {

            CraftOpportunitiesView(
                viewModel: craftOpportunitiesViewModel
            )
            .tabItem {
                Label(
                    "Fırsatlar",
                    systemImage: "chart.line.uptrend.xyaxis"
                )
            }

            MarketFlipView(
                viewModel: marketFlipViewModel,
                variants: flipVariants
            )
            .tabItem {
                Label(
                    "Flipping",
                    systemImage: "arrow.left.arrow.right"
                )
            }

            CraftItemListView(
                viewModel: craftCalculatorEntryViewModel
            )
            .tabItem {
                Label(
                    "Craft",
                    systemImage: "hammer"
                )
            }
        }
        .task {
            loadFlipItems()
        }
    }

    private func loadFlipItems() {
        do {
            let items = try itemListService.fetchItems()

            print("ITEM COUNT:", items.count)

            let variants = items.flatMap {
                ItemVariantMapper.createVariants($0)
            }

            print("VARIANT COUNT:", variants.count)

            var seenItemIDs: Set<String> = []

            flipVariants = variants.filter { variant in
                seenItemIDs.insert(
                    variant.uniqueName
                ).inserted
            }

            print("FLIP VARIANTS:", flipVariants.count)

        } catch {
            print("❌ JSON ERROR:", error)
            flipVariants = []
        }
    }
}
