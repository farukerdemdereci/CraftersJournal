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

    // MARK: - Constants

    private static let resourceDisplayNames: [String: String] = {
        let items = (try? ItemListService().fetchItems()) ?? []

        var displayNames: [String: String] = [:]

        for item in items {
            displayNames[item.uniqueName] =
                item.displayName ?? item.uniqueName
        }

        return displayNames
    }()

    // MARK: - Properties

    let variant: ItemVariant

    var quantity = 100
    var useFocus = false
    var dailyProductionBonus: DailyProductionBonus = .none

    private(set) var result: CraftCalculationResult

    private(set) var isLoadingPrices = false
    private(set) var isLoadingAssistant = false

    private(set) var averageSellPrice = 0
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
            quantity: 100,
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

            _ = try await (resourcePrices, itemPrices)

            calculate()

        } catch {
            print("Craft calculator market error:", error)
        }
    }

    // MARK: - Price Loading

    private func loadResourcePrices() async throws {
        let resourceIDs = result.resources.map {
            AODBResourceIDMapper.createResourcesName(
                $0.resourceID
            )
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

    private func buildResourceCosts(
        resources: [CraftResourceRequirement]
    ) -> [CraftResourceCost] {
        resources.compactMap { resource -> CraftResourceCost? in
            let marketResourceID =
                AODBResourceIDMapper.createResourcesName(
                    resource.resourceID
                )

            guard let price =
                cachedUnitPrices[marketResourceID]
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

    // MARK: - Preview

    convenience init(
        previewVariant: ItemVariant
    ) {
        self.init(
            variant: previewVariant
        )

        let resources = [
            CraftResourceRequirement(
                resourceID: "T4_METALBAR_LEVEL3",
                displayName: "Exceptional Steel Bar",
                baseAmount: 2000,
                requiredAmount: 1511
            ),
            CraftResourceRequirement(
                resourceID: "T4_LEATHER_LEVEL3",
                displayName: "Exceptional Worked Leather",
                baseAmount: 1200,
                requiredAmount: 908
            ),
            CraftResourceRequirement(
                resourceID: "T4_ARTEFACT_MAIN_SWORD_LEVEL1",
                displayName: "Adept's Demonic Blade",
                baseAmount: 100,
                requiredAmount: 100
            )
        ]

        let resourceCosts = [
            CraftResourceCost(
                resourceID: "T4_METALBAR_LEVEL3",
                displayName: "Exceptional Steel Bar",
                requiredAmount: 1511,
                city: "Thetford",
                unitPrice: 7356
            ),
            CraftResourceCost(
                resourceID: "T4_LEATHER_LEVEL3",
                displayName: "Exceptional Worked Leather",
                requiredAmount: 908,
                city: "Bridgewatch",
                unitPrice: 7993
            ),
            CraftResourceCost(
                resourceID: "T4_ARTEFACT_MAIN_SWORD_LEVEL1",
                displayName: "Adept's Demonic Blade",
                requiredAmount: 100,
                city: "Lymhurst",
                unitPrice: 6969
            )
        ]

        result = CraftCalculationResult(
            quantity: 100,
            returnRate: 0.248,
            resources: resources,
            resourceCosts: resourceCosts
        )
    }
}
