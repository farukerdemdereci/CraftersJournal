//
//  MarketFlipOpportunity.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.09.2026.
//

import Foundation

struct MarketFlipOpportunity: Identifiable {

    let itemID: String
    let displayName: String

    let tier: Int
    let enchantment: Int
    let quality: Int

    let buyCity: String
    let buyPrice: Int
    let buyPriceDate: Date?

    let sellCity: String
    let sellPrice: Int
    let sellPriceDate: Date?

    let profit: Int
    let profitMargin: Double

    var id: String {
        "\(itemID)_\(quality)_\(buyCity)_\(sellCity)"
    }
}
