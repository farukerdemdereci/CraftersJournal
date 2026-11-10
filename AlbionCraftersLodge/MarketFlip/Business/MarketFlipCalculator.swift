//
//  MarketFlipCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 16.10.2026.
//

import Foundation

struct MarketFlipCalculator {

    func calculate(
        variants: [ItemVariant],
        marketPrices: [MarketPriceLastKnown]
    ) -> [MarketFlipOpportunity] {

        let variantsByID = Dictionary(
            uniqueKeysWithValues: variants.map { variant in
                (
                    variant.uniqueName,
                    variant
                )
            }
        )

        let groupedPrices = Dictionary(
            grouping: marketPrices
        ) { marketPrice in
            MarketFlipKey(
                itemID: marketPrice.itemID,
                quality: marketPrice.quality
            )
        }

        var opportunities: [MarketFlipOpportunity] = []

        for (key, prices) in groupedPrices {

            guard let variant = variantsByID[
                key.itemID
            ] else {
                continue
            }

            guard let opportunity = calculateOpportunity(
                variant: variant,
                quality: key.quality,
                prices: prices
            ) else {
                continue
            }

            opportunities.append(
                opportunity
            )
        }

        return opportunities
    }


    // MARK: - Opportunity

    private func calculateOpportunity(
        variant: ItemVariant,
        quality: Int,
        prices: [MarketPriceLastKnown]
    ) -> MarketFlipOpportunity? {

        let buyPrices = prices.filter { marketPrice in
            marketPrice.sellPriceMin > 0
        }

        let sellPrices = prices.filter { marketPrice in
            marketPrice.buyPriceMax > 0
        }

        guard
            !buyPrices.isEmpty,
            !sellPrices.isEmpty
        else {
            return nil
        }

        var bestBuyPrice: MarketPriceLastKnown?
        var bestSellPrice: MarketPriceLastKnown?
        var bestProfit = 0

        for buyPrice in buyPrices {

            for sellPrice in sellPrices {

                guard buyPrice.city != sellPrice.city else {
                    continue
                }

                let profit =
                    sellPrice.buyPriceMax
                    - buyPrice.sellPriceMin

                if profit > bestProfit {
                    bestProfit = profit
                    bestBuyPrice = buyPrice
                    bestSellPrice = sellPrice
                }
            }
        }

        guard
            let bestBuyPrice,
            let bestSellPrice,
            bestProfit > 0
        else {
            return nil
        }

        let profitMargin =
            Double(bestProfit)
            / Double(bestBuyPrice.sellPriceMin)
            * 100

        return MarketFlipOpportunity(
            itemID: variant.uniqueName,
            displayName: variant.displayName,
            tier: variant.tier,
            enchantment: variant.enchantment,
            quality: quality,
            buyCity: bestBuyPrice.city,
            buyPrice: bestBuyPrice.sellPriceMin,
            buyPriceDate: bestBuyPrice.sellPriceMinDate,
            sellCity: bestSellPrice.city,
            sellPrice: bestSellPrice.buyPriceMax,
            sellPriceDate: bestSellPrice.buyPriceMaxDate,
            profit: bestProfit,
            profitMargin: profitMargin
        )
    }


    // MARK: - Key

    private struct MarketFlipKey: Hashable {
        let itemID: String
        let quality: Int
    }
}
