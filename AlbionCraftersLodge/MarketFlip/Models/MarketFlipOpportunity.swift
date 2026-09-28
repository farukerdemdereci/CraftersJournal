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
    
    let quality: ItemQuality

    let sourceCity: String
    let sourcePrice: Int
    let sourceDate: String

    let targetCity: String
    let targetPrice: Int
    let targetDate: String

    var id: String {
        "\(itemID)-\(quality.rawValue)-\(sourceCity)-\(targetCity)"
    }

    var grossProfit: Int {
        targetPrice - sourcePrice
    }

    var profitMargin: Double {
        guard sourcePrice > 0 else {
            return 0
        }

        return Double(grossProfit) / Double(sourcePrice) * 100
    }
}
