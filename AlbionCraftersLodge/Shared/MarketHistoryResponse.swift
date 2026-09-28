//
//  MarketHistoryResponse.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 27.09.2026.
//

import Foundation

struct MarketHistoryResponse: Decodable {
    let location: String
    let itemID: String
    let quality: Int
    let data: [MarketHistoryPoint]
    
    enum CodingKeys: String, CodingKey {
        case location
        case itemID = "item_id"
        case quality
        case data
    }
}

struct MarketHistoryPoint: Decodable {
    let itemCount: Int
    let averagePrice: Int
    let timestamp: String
        enum CodingKeys: String, CodingKey {
                case itemCount = "item_count"
                case averagePrice = "avg_price"
                case timestamp
    }
}
