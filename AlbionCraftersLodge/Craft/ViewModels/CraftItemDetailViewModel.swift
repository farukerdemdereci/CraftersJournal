//
//  CraftCalculatorViewModel.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.09.2026.
//

import Foundation
import Observation

@Observable
final class CraftItemDetailViewModel {

    // MARK: - Dependencies

    private let marketService: MarketServiceProtocol
    private let minimumSalePriceCalculator = MinimumSalePriceCalculator()
    private(set) var minimumSalePricesByCity: [MinimumSalePriceCity] = []
    private(set) var salePriceHistoryDays: Int?
    private let markets = RegularMarkets.values

    // MARK: - Properties

    let variant: ItemVariant

    var quantity = 1
    var useFocus = false
    var dailyProductionBonus: DailyProductionBonus = .none

    private(set) var result: CraftCalculationResult

    private(set) var isLoadingPrices = false

    private(set) var averageSellPrice = 0
    private(set) var minimumSalePrice = 0
    private(set) var estimatedRevenue = 0
    private(set) var estimatedProfit = 0

    private var cachedUnitPrices: [String: MarketPrice] = [:]

    // MARK: - Init

    init(
        variant: ItemVariant,
        marketService: MarketServiceProtocol = MarketService()
    ) {
        self.variant = variant
        self.marketService = marketService

        let calculation = CraftCalculator.calculate(
            variant: variant,
            quantity: 1,
            useFocus: false,
            dailyProductionBonus: .none
        )

        let resources = Self.makeResources(
            from: calculation.resources
        )

        self.result = CraftCalculationResult(
            quantity: calculation.quantity,
            returnRate: calculation.returnRate,
            resources: resources,
            resourceCosts: []
        )
    }

    // MARK: - Calculation

    func calculate() {
        let calculation = CraftCalculator.calculate(
            variant: variant,
            quantity: quantity,
            useFocus: useFocus,
            dailyProductionBonus: dailyProductionBonus
        )

        let resources = Self.makeResources(
            from: calculation.resources
        )

        let resourceCosts = buildResourceCosts(
            resources: resources
        )

        result = CraftCalculationResult(
            quantity: calculation.quantity,
            returnRate: calculation.returnRate,
            resources: resources,
            resourceCosts: resourceCosts
        )

        calculateEstimatedProfit()
    }

    // MARK: - Market Data

    func loadMarketData() async {
        isLoadingPrices = true

        defer {
            isLoadingPrices = false
        }

        do {
            async let resourcePrices: Void = loadResourcePrices()
            async let itemPrices: Void = loadItemPrices()
            async let minimumSalePrice: Void = loadMinimumSalePrice()

            _ = try await (
                resourcePrices,
                itemPrices,
                minimumSalePrice
            )

            calculate()

        } catch {
            print("Craft calculator market error:", error)
        }
    }

    // MARK: - Price Loading

    private func loadResourcePrices() async throws {
        let resourceIDs = result.resources.map {
            $0.resourceID
        }

        guard !resourceIDs.isEmpty else {
            return
        }

        let prices = try await marketService.fetchPrices(
            for: resourceIDs
        )

        cacheCheapestPrices(prices)
    }

    private func loadItemPrices() async throws {
        let prices = try await marketService.fetchPrices(
            for: [variant.uniqueName]
        )

        calculateAverageSellPrice(prices)
    }

    private func loadMinimumSalePrice() async throws {
        let history = try await marketService.fetchHistory(
            for: [
                variant.uniqueName
            ],
            locations: markets,
            qualities: [
                ItemQuality.normal.rawValue,
                ItemQuality.good.rawValue
            ],
            days: 30
        )

        guard let result = minimumSalePriceCalculator.calculateWithFallback(
            history: history,
            locations: markets
        ) else {
            minimumSalePrice = 0
            minimumSalePricesByCity = []
            salePriceHistoryDays = nil
            return
        }

        minimumSalePrice = result.price
        salePriceHistoryDays = result.historyDays

        let cutoffDate = Calendar.current.date(
            byAdding: .day,
            value: -result.historyDays,
            to: Date()
        )!

        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.calendar = Calendar(identifier: .gregorian)

        let cutoffDay = formatter.string(from: cutoffDate)

        let filteredHistory = history.compactMap { response -> MarketHistoryResponse? in

            let filteredData = response.data.filter {
                String($0.timestamp.prefix(10)) >= cutoffDay
            }

            guard !filteredData.isEmpty else {
                return nil
            }

            return MarketHistoryResponse(
                location: response.location,
                itemID: response.itemID,
                quality: response.quality,
                data: filteredData
            )
        }

        minimumSalePricesByCity = minimumSalePriceCalculator.cityPrices(
            history: filteredHistory,
            locations: markets,
            quality: result.quality
        )
    }

    // MARK: - Price Cache

    private func cacheCheapestPrices(_ prices: [MarketPrice]) {
        cachedUnitPrices.removeAll()

        let grouped = Dictionary(grouping: prices) {
            $0.itemID
        }

        for (resourceID, resourcePrices) in grouped {
            let validPrices = resourcePrices.filter {
                $0.sellPriceMin > 0 &&
                $0.city != "Black Market"
            }

            guard let cheapest = validPrices.min(by: {
                    $0.sellPriceMin < $1.sellPriceMin
                }
            ) else {
                continue
            }

            cachedUnitPrices[resourceID] = cheapest
        }
    }

    // MARK: - Sell Price

    private func calculateAverageSellPrice(_ prices: [MarketPrice]) {
        let validPrices = prices.filter {
            $0.itemID == variant.uniqueName &&
            $0.sellPriceMin > 0 &&
            $0.city != "Black Market"
        }

        guard !validPrices.isEmpty else {
            averageSellPrice = 0
            return
        }

        let total = validPrices.reduce(0) {
            $0 + $1.sellPriceMin
        }

        averageSellPrice = total / validPrices.count
    }

    // MARK: - Resource Costs

    private func buildResourceCosts(resources: [CraftResourceRequirement]) -> [CraftResourceCost] {

        resources.compactMap { resource -> CraftResourceCost? in
            let marketResourceID = resource.resourceID

            guard let price = cachedUnitPrices[marketResourceID]
            else {
                return nil
            }

            return CraftResourceCost(
                resourceID: resource.resourceID,
                displayName: resource.displayName,
                requiredAmount: resource.requiredAmount,
                city: price.city,
                unitPrice: price.sellPriceMin
            )
        }
    }

    // MARK: - Profit

    private func calculateEstimatedProfit() {
        guard quantity > 0, averageSellPrice > 0 else {
            estimatedRevenue = 0
            estimatedProfit = 0
            return
        }

        estimatedRevenue = averageSellPrice * quantity
        estimatedProfit = estimatedRevenue - result.totalCraftCost
    }

    // MARK: - Resource Mapping

    private static func makeResources(from resources: [CraftResourceRequirement]) -> [CraftResourceRequirement] {

        resources.map { resource in
            CraftResourceRequirement(
                resourceID: resource.resourceID,
                displayName: ResourceDisplayNameMapper.displayName(
                    for: resource.resourceID
                ),
                baseAmount: resource.baseAmount,
                requiredAmount: resource.requiredAmount
            )
        }
    }
}
