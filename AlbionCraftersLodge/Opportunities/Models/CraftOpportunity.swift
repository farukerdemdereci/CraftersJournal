//
//  CraftOpportunity.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 1.09.2026.
//

import Foundation

struct CraftOpportunity: Identifiable {
    let variant: ItemVariant
    let craftCost: Int
    let goodAverageSalePrice: Int
    let resourceReturnValue: Int
    let liquidity: OpportunityLiquidityResult
    let salePriceHistoryDays: Int
    let salePriceCityCount: Int

    var id: String {
        variant.uniqueName
    }

    var profit: Int {
        goodAverageSalePrice + resourceReturnValue - craftCost
    }

    var profitMargin: Double {
        guard craftCost > 0 else { return 0 }
        return Double(profit) / Double(craftCost) * 100
    }
}
