//
//  MarketPriceLastKnown.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 14.10.2026.
//

import Foundation

struct MarketPriceLastKnown: Codable {
    let itemID: String
    let city: String
    let quality: Int

    let sellPriceMin: Int
    let sellPriceMinDate: Date?

    let buyPriceMax: Int
    let buyPriceMaxDate: Date?

    enum CodingKeys: String, CodingKey {
        case itemID = "item_id"
        case city
        case quality

        case sellPriceMin = "sell_price_min"
        case sellPriceMinDate = "sell_price_min_date"

        case buyPriceMax = "buy_price_max"
        case buyPriceMaxDate = "buy_price_max_date"
    }
}
