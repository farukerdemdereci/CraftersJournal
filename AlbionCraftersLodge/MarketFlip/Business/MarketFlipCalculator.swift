//
//  MarketFlipCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.09.2026.
//

import Foundation

enum MarketFlipCalculator {

    static func calculate(prices: [MarketPrice], variants: [ItemVariant]) -> [MarketFlipOpportunity] {

        var opportunities: [MarketFlipOpportunity] = []

        let displayNamesByItemID = Dictionary(
            uniqueKeysWithValues: variants.map {
                ($0.uniqueName, $0.displayName)
            }
        )

        let groupedByItem = Dictionary(grouping: prices) { price in
            "\(price.itemID)-\(price.quality)"
        }

        for group in groupedByItem.values {

            for sourcePrice in group {

                guard
                    sourcePrice.sellPriceMin > 0,
                    sourcePrice.city != "Black Market",
                    let quality = ItemQuality(
                        rawValue: sourcePrice.quality
                    )
                else {
                    continue
                }

                for targetPrice in group {

                    guard sourcePrice.city != targetPrice.city else {
                        continue
                    }

                    guard let target = targetInfo(from: targetPrice) else {
                        continue
                    }

                    let profit = target.value - sourcePrice.sellPriceMin

                    guard profit > 0 else {
                        continue
                    }

                    let displayName = displayNamesByItemID[sourcePrice.itemID] ?? sourcePrice.itemID

                    let opportunity = MarketFlipOpportunity(
                        itemID: sourcePrice.itemID,
                        displayName: displayName,
                        quality: quality,
                        sourceCity: sourcePrice.city,
                        sourcePrice: sourcePrice.sellPriceMin,
                        sourceDate: sourcePrice.sellPriceMinDate,
                        targetCity: targetPrice.city,
                        targetPrice: target.value,
                        targetDate: target.date
                    )

                    opportunities.append(opportunity)
                }
            }
        }

        return opportunities.sorted {
            $0.grossProfit > $1.grossProfit
        }
    }

    private static func targetInfo(from price: MarketPrice) -> (value: Int, date: String)? {

        guard price.buyPriceMax > 0 else {
            return nil
        }

        return (value: price.buyPriceMax, date: price.buyPriceMaxDate)
    }
}
