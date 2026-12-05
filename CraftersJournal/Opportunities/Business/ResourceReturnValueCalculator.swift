//
//  ResourceReturnValueCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

struct ResourceReturnValueCalculator {

    func calculate(
        recipe: ResolvedRecipe,
        marketPricesByItemID: [String: [MarketPriceLastKnown]],
        returnRate: Double
    ) -> Int? {

        var totalReturnValue = 0

        for resource in recipe.resources {

            guard resource.isReturnable else {
                continue
            }

            let returnedAmount = Int(
                Double(resource.count) * returnRate
            )

            guard returnedAmount > 0 else {
                continue
            }

            guard let marketPrice = findLowestPrice(
                itemID: resource.uniqueName,
                marketPricesByItemID: marketPricesByItemID
            ) else {
                return nil
            }

            totalReturnValue +=
                returnedAmount
                * marketPrice.sellPriceMin
        }

        return totalReturnValue
    }


    // MARK: - Market Price

    private func findLowestPrice(
        itemID: String,
        marketPricesByItemID: [String: [MarketPriceLastKnown]]
    ) -> MarketPriceLastKnown? {

        guard let prices = marketPricesByItemID[
            itemID
        ] else {
            return nil
        }

        return prices
            .filter { marketPrice in
                marketPrice.quality == 1 &&
                marketPrice.sellPriceMin > 0
            }
            .min { first, second in
                first.sellPriceMin < second.sellPriceMin
            }
    }
}
