//
//  ItemListViewModel.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 26.08.2026.
//

import Foundation
import Observation

@Observable
final class CraftOpportunitiesViewModel {

    private let itemListService: ItemListServiceProtocol
    private let marketService: MarketServiceProtocol
    private let opportunityCalculator: OpportunityCalculator

    private(set) var state: ViewState = .idle

    private(set) var variants: [ItemVariant] = []
    private(set) var opportunities: [CraftOpportunity] = []
    private(set) var dailyProductionBonuses: [String] = []

    private var itemHistory: [MarketHistoryResponse] = []
    private var resourceAveragePrices: [String: Int] = [:]

    let markets: [String] = [
        "Lymhurst",
        "Bridgewatch",
        "Martlock",
        "Thetford",
        "Fort Sterling",
        "Brecilien",
        "Caerleon",
        "Black Market"
    ]

    let allCategories: [String] = AllowedCategories.values.sorted()

    private(set) var selectedCategories: Set<String> = []

    init(
        itemListService: ItemListServiceProtocol = ItemListService(),
        marketService: MarketServiceProtocol = MarketService(),
        opportunityCalculator: OpportunityCalculator = OpportunityCalculator()
    ) {
        self.itemListService = itemListService
        self.marketService = marketService
        self.opportunityCalculator = opportunityCalculator
    }

    func loadOpportunities() async {
        state = .loading

        do {
            try loadItems()

            dailyProductionBonuses = try await marketService.fetchDailyProductionBonuses()

            print("Daily Production Bonuses:", dailyProductionBonuses)

            try await loadItemHistory()
            try await loadResourceHistory()

            calculateOpportunities()

            state = .loaded
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    func toggleCategory(_ category: String) {
        if selectedCategories.contains(category) {
            selectedCategories.remove(category)
        } else {
            selectedCategories.insert(category)
        }

        calculateOpportunities()
    }

    func clearCategories() {
        selectedCategories.removeAll()
        calculateOpportunities()
    }

    private func loadItems() throws {
        let items = try itemListService.fetchItems()

        variants = items
            .filter {
                AllowedCategories.values.contains($0.category) &&
                !$0.uniqueName.contains("_ARTEFACT_") &&
                !$0.uniqueName.hasSuffix("_BP") &&
                !$0.uniqueName.hasPrefix("UNIQUE_")
            }
            .flatMap {
                ItemVariantMapper.createVariants($0)
            }
            .filter {
                !$0.recipes.isEmpty
            }

        print("Variant count: \(variants.count)")
    }

    private func loadItemHistory() async throws {
        let itemIDs = variants.map(\.uniqueName)

        itemHistory = try await marketService.fetchHistory(
            for: itemIDs,
            locations: markets,
            qualities: [
                ItemQuality.normal.rawValue,
                ItemQuality.good.rawValue,
                ItemQuality.outstanding.rawValue,
                ItemQuality.excellent.rawValue,
                ItemQuality.masterpiece.rawValue
            ],
            days: 7
        )
    }

    private func loadResourceHistory() async throws {
        let resourceIDs = ResourceMarketResolver.marketIDs(
            for: variants
        )

        let resourceHistory = try await marketService.fetchHistory(
            for: resourceIDs,
            locations: markets,
            qualities: [
                ItemQuality.normal.rawValue
            ],
            days: 7
        )

        let groupedHistory = Dictionary(grouping: resourceHistory) {
            $0.itemID
        }

        var averagePrices: [String: Int] = [:]

        for (itemID, history) in groupedHistory {

            guard let summary = MarketHistoryAnalyzer.calculateSummary(
                history: history
            ) else {
                continue
            }

            averagePrices[itemID] = summary.averagePrice
        }

        resourceAveragePrices = averagePrices
    }

    private func calculateOpportunities() {
        opportunities = opportunityCalculator.calculate(
            variants: variants,
            selectedCategories: selectedCategories,
            itemHistory: itemHistory,
            resourceAveragePrices: resourceAveragePrices
        )

        sortOpportunities()

        print("Valid opportunities: \(opportunities.count)")
    }

    private func sortOpportunities() {
        opportunities.sort {
            $0.profit > $1.profit
        }
    }
    convenience init(
        previewOpportunity: CraftOpportunity
    ) {
        self.init()

        state = .loaded
        opportunities = [
            previewOpportunity
        ]
        dailyProductionBonuses = [
            "COMMON_TOOLS",
            "RARE_HOLYSTAFF"
        ]
    }
}

