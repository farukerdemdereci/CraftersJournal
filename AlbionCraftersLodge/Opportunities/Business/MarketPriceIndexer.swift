//
//  MarketPriceIndexer.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 11.09.2026.
//

import Foundation

enum MarketPriceIndexer {
    static func byItemAndCity(from prices: [MarketPrice]) -> [String: [String: MarketPrice]] {
        var result: [String: [String: MarketPrice]] = [:]

        for price in prices {
            guard price.sellPriceMin > 0 else {
                continue
            }

            let currentPrice = result[price.itemID]?[price.city]

            if let currentPrice {
                if price.sellPriceMin < currentPrice.sellPriceMin {
                    result[price.itemID, default: [:]][price.city] = price
                }
                
            } else {
                result[price.itemID, default: [:]][price.city] = price
            }
        }

        return result
    }

    static func lowestByItem(from prices: [MarketPrice]) -> [String: MarketPrice] {
        var result: [String: MarketPrice] = [:]

        for price in prices {
            guard price.sellPriceMin > 0 else {
                continue
            }

            if let currentPrice = result[price.itemID] {

                if price.sellPriceMin < currentPrice.sellPriceMin {
                    result[price.itemID] = price
                }

            } else {
                result[price.itemID] = price
            }
        }

        return result
    }
}
