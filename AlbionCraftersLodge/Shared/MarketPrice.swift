//
//  MarketPrice.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.08.2026.
//

import Foundation

struct MarketPrice: Decodable {

    let itemID: String
    let city: String
    let quality: Int

    let sellPriceMin: Int
    let sellPriceMinDate: String

    let buyPriceMax: Int
    let buyPriceMaxDate: String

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

extension MarketPrice {

    var effectivePrice: Int {
        city == "Black Market"
        ? buyPriceMax
        : sellPriceMin
    }

    var effectivePriceDate: String {
        city == "Black Market"
        ? buyPriceMaxDate
        : sellPriceMinDate
    }
}
