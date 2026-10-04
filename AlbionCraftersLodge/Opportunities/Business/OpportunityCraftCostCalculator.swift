//
//  CraftCostCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.08.2026.
//

import Foundation

struct OpportunityCraftCostCalculator {

    static func returnRate(isFocusEnabled: Bool) -> Double {
        let productionBonus = isFocusEnabled ? 92.0 : 33.0
        return productionBonus / (100.0 + productionBonus)
    }

    func calculate(for variant: ItemVariant, isFocusEnabled: Bool, resourceAveragePrices: [String: Int]) -> (cost: Int, returnValue: Int, recipe: Recipe)? {

        var lowestCost: Int?
        var selectedReturnValue: Int?
        var selectedRecipe: Recipe?

        for recipe in variant.recipes {

            guard let result = calculateRecipeCost(
                for: recipe,
                variant: variant,
                isFocusEnabled: isFocusEnabled,
                resourceAveragePrices: resourceAveragePrices
            ) else {
                continue
            }

            if lowestCost == nil || result.cost < lowestCost! {
                lowestCost = result.cost
                selectedReturnValue = result.returnValue
                selectedRecipe = recipe
            }
        }

        guard let lowestCost,
              let selectedReturnValue,
              let selectedRecipe else {
            return nil
        }

        return (
            cost: lowestCost,
            returnValue: selectedReturnValue,
            recipe: selectedRecipe
        )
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
    ) -> (cost: Int, returnValue: Int)? {

        var totalCost = 0
        var totalReturnValue = 0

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

            totalCost += count * price

            if resource.maxReturnAmount != "0" {

                let returnedCount = Int(
                    Double(count) * Self.returnRate(
                        isFocusEnabled: isFocusEnabled
                    )
                )

                totalReturnValue += returnedCount * price
            }
        }

        return (
            cost: totalCost,
            returnValue: totalReturnValue
        )
    }

    static func resourceCost(effectiveCount: Int, price: MarketPrice?) -> Int {
        guard let price else {
            return 0
        }

        return effectiveCount * price.sellPriceMin
    }
}
