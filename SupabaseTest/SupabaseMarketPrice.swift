//
//  SupabaseMarketPrice.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 4.10.2026.
//

import Foundation

struct SupabaseMarketPrice: Decodable {

    let itemID: String
    let city: String
    let quality: Int
    let sellPriceMin: Int
    let buyPriceMax: Int
    let sellPriceMinDate: Date
    let buyPriceMaxDate: Date

    enum CodingKeys: String, CodingKey {
        case itemID = "item_id"
        case city
        case quality
        case sellPriceMin = "sell_price_min"
        case buyPriceMax = "buy_price_max"
        case sellPriceMinDate = "sell_price_min_date"
        case buyPriceMaxDate = "buy_price_max_date"
    }
}
