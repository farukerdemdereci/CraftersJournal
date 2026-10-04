//
//  ItemListViewModel.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 26.08.2026.
//

import Foundation
import Observation

@Observable
final class OpportunitiesViewModel {

    private let itemListService: ItemListServiceProtocol
    private let marketService: MarketServiceProtocol
    private let opportunityCalculator: OpportunityCalculator

    private(set) var state: ViewState = .idle
    private(set) var dailyProductionBonusState: ViewState = .idle
    
    private(set) var variants: [ItemVariant] = []
    private(set) var opportunities: [CraftOpportunity] = []
    private(set) var dailyProductionBonuses: [String] = []

    private var itemHistory: [MarketHistoryResponse] = []
    private var resourceAveragePrices: [String: Int] = [:]

    let markets: [String] = RegularMarkets.values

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

        async let dailyProductionBonusTask: Void = loadDailyProductionBonuses()

        do {
            try loadItems()

            try await loadItemHistory()
            try await loadCurrentResourcePrices()

            calculateOpportunities()

            state = .loaded
        } catch {
            state = .error(error.localizedDescription)
        }

        _ = await dailyProductionBonusTask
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

        variants = ItemVariantMapper.createCraftableVariants(
            from: items
        )
    }

    private func loadDailyProductionBonuses() async {
        dailyProductionBonusState = .loading

        do {
            dailyProductionBonuses = try await marketService.fetchDailyProductionBonuses()

            dailyProductionBonusState = .loaded

            print(
                "Daily Production Bonuses:",
                dailyProductionBonuses
            )
        } catch {
            dailyProductionBonuses = []
            dailyProductionBonusState = .error(error.localizedDescription)

            print(
                "Daily Production Bonuses could not be loaded:",
                error.localizedDescription
            )
        }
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
                ItemQuality.excellent.rawValue
            ],
            days: 30
        )
    }

    private func loadCurrentResourcePrices() async throws {
        let resourceIDs = ResourceMarketResolver.marketIDs(
            for: variants
        )

        let prices = try await marketService.fetchPrices(
            for: resourceIDs
        )

        let validPrices = prices.filter {
            $0.sellPriceMin > 0 &&
            markets.contains($0.city)
        }

        let groupedPrices = Dictionary(grouping: validPrices) {
            $0.itemID
        }

        var currentPrices: [String: Int] = [:]

        for (itemID, prices) in groupedPrices {

            guard let cheapestPrice = prices.min(by: {
                $0.sellPriceMin < $1.sellPriceMin
            }) else {
                continue
            }

            currentPrices[itemID] = cheapestPrice.sellPriceMin
        }

        resourceAveragePrices = currentPrices
    }

    private func calculateOpportunities() {
        opportunities = opportunityCalculator.calculate(
            variants: variants,
            selectedCategories: selectedCategories,
            itemHistory: itemHistory,
            resourceAveragePrices: resourceAveragePrices
        )

        sortOpportunities()

        printSalePriceDistribution()
        printSalePriceCityCoverage()

        print("Valid opportunities: \(opportunities.count)")
    }

    private func sortOpportunities() {
        opportunities.sort {
            $0.profit > $1.profit
        }
    }

    private func printSalePriceCityCoverage() {

        print("7D Sale Price City Coverage")

        for cityCount in 1...6 {

            let count = opportunities.filter {
                $0.salePriceHistoryDays == 7 &&
                $0.salePriceCityCount == cityCount
            }.count

            print("\(cityCount) Cities: \(count)")
        }

        print("30D Sale Price City Coverage")

        for cityCount in 1...6 {

            let count = opportunities.filter {
                $0.salePriceHistoryDays == 30 &&
                $0.salePriceCityCount == cityCount
            }.count

            print("\(cityCount) Cities: \(count)")
        }
    }

    private func printSalePriceDistribution() {

        let sevenDays = opportunities.filter {
            $0.salePriceHistoryDays == 7
        }.count

        let thirtyDays = opportunities.filter {
            $0.salePriceHistoryDays == 30
        }.count

        print("""
        Sale Price Distribution
        7 Days: \(sevenDays)
        30 Days: \(thirtyDays)
        """)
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
