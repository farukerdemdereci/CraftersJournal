//
//  MarketHistoryCache.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

struct MarketHistoryCache: Codable {
    let version: String
    let histories: [MarketHistory]
}
