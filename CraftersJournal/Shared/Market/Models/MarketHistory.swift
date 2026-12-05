//
//  MarketHistory.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

struct MarketHistory: Codable, Identifiable {

    let itemID: String
    let category: String

    let history: Int
    let prices: [MarketHistoryCityPrice]

    let liquidity: OpportunityLiquidity

    var id: String {
        itemID
    }


    // MARK: - Coding Keys

    enum CodingKeys: String, CodingKey {
        case itemID = "item_id"
        case category
        case history
        case prices
        case liquidity
    }
}

struct MarketHistoryCityPrice: Codable, Identifiable {

    let city: String
    let price: Double

    var id: String {
        city
    }
}
