//
//  OpportunityCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 10.09.2026.
//

import Foundation

struct OpportunityCalculator {

    private let craftCostCalculator = OpportunityCraftCostCalculator()
    private let liquidityCalculator = OpportunityLiquidityCalculator()
    private let minimumSalePriceCalculator = MinimumSalePriceCalculator()

    private let locations = RegularMarkets.values

    func calculate(
        variants: [ItemVariant],
        selectedCategories: Set<String>,
        itemHistory: [MarketHistoryResponse],
        resourceAveragePrices: [String: Int]
    ) -> [CraftOpportunity] {

        var result: [CraftOpportunity] = []

        let historyByItemID = Dictionary(grouping: itemHistory, by: \.itemID)

        for variant in variants {

            if !selectedCategories.isEmpty &&
                !selectedCategories.contains(variant.category) {
                continue
            }

            let variantHistory = historyByItemID[variant.uniqueName] ?? []

            guard let craftResult = craftCostCalculator.calculate(
                for: variant, isFocusEnabled: false,
                resourceAveragePrices: resourceAveragePrices
            ),

            let salePriceResult = minimumSalePriceCalculator.calculateWithFallback(
                history: variantHistory,
                locations: locations
            ) else {
                continue
            }

            let liquidity = liquidityCalculator.calculate(
                variant: variant,
                history: variantHistory,
                locations: locations
            )

            let opportunity = CraftOpportunity(
                variant: variant,
                craftCost: craftResult.cost,
                goodAverageSalePrice: salePriceResult.price,
                resourceReturnValue: craftResult.returnValue,
                liquidity: liquidity,
                salePriceHistoryDays: salePriceResult.historyDays,
                salePriceCityCount: salePriceResult.cityCount
            )

            result.append(opportunity)
        }

        return result
    }
}
