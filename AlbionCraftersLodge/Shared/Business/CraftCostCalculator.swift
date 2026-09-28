//
//  CraftCostCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.08.2026.
//

import Foundation

struct CraftCostCalculator {

    static func returnRate(isFocusEnabled: Bool) -> Double {
        let productionBonus = isFocusEnabled ? 92.0 : 33.0
        return productionBonus / (100.0 + productionBonus)
    }

    func calculate(for variant: ItemVariant, isFocusEnabled: Bool, resourceAveragePrices: [String: Int]) -> (cost: Int, recipe: Recipe)? {

        var lowestCost: Int?
        var selectedRecipe: Recipe?

        for recipe in variant.recipes {

            guard let cost = calculateRecipeCost(
                for: recipe,
                variant: variant,
                isFocusEnabled: isFocusEnabled,
                resourceAveragePrices: resourceAveragePrices
            ) else {
                continue
            }

            if lowestCost == nil || cost < lowestCost! {
                lowestCost = cost
                selectedRecipe = recipe
            }
        }

        guard let lowestCost, let selectedRecipe else {
            return nil
        }

        return (cost: lowestCost, recipe: selectedRecipe)
    }

    static func effectiveResourceCount(required: Int, isFocusEnabled: Bool) -> Int {

        let productionBonus = isFocusEnabled ? 92.0 : 33.0
        let returnRate = productionBonus / (100.0 + productionBonus)

        let returned = Int(
            Double(required) * returnRate
        )

        return required - returned
    }

    private func calculateRecipeCost(
        for recipe: Recipe,
        variant: ItemVariant,
        isFocusEnabled: Bool,
        resourceAveragePrices: [String: Int]
    ) -> Int? {

        var totalCost = 0

        for resource in recipe.resources {

            let marketName = ResourceMarketResolver.marketName(
                for: resource,
                variant: variant,
                availablePrices: resourceAveragePrices
            )

            guard let price = resourceAveragePrices[marketName],
                  let count = Int(resource.count) else {
                return nil
            }

            let effectiveCount: Int

            if resource.maxReturnAmount != "0" {
                effectiveCount = Self.effectiveResourceCount(
                    required: count,
                    isFocusEnabled: isFocusEnabled
                )
            } else {
                effectiveCount = count
            }

            totalCost += effectiveCount * price
        }

        return totalCost
    }

    static func resourceCost(effectiveCount: Int, price: MarketPrice?) -> Int {
        guard let price else {
            return 0
        }

        return effectiveCount * price.sellPriceMin
    }
}
