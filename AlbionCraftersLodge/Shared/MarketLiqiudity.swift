//
//  MarketLiqiudity.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.09.2026.
//

import Foundation

struct MarketLiquidity: Identifiable {

    let itemID: String
    let city: String
    let quality: Int
    let averageDailyVolume: Int
    let averageSellPrice: Int

    var id: String {
        "\(itemID)-\(city)-\(quality)"
    }
}
