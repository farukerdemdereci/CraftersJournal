//
//  MarketPriceLastKnownCache.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

struct MarketPriceLastKnownCache: Codable {
    let cachedAt: Date
    let prices: [MarketPriceLastKnown]
}
