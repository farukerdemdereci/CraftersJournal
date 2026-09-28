//
//  CraftOpportunity.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 1.09.2026.
//

struct CraftOpportunity: Identifiable {

    let variant: ItemVariant
    let craftCost: Int
    let goodAverageSalePrice: Int
    let weeklySalesByQuality: [QualityWeeklySales]

    var id: String {
        variant.uniqueName
    }

    var weeklySalesCount: Int {
        weeklySalesByQuality.reduce(0) {
            $0 + $1.amount
        }
    }

    var profit: Int {
        goodAverageSalePrice - craftCost
    }

    var profitMargin: Double {
        guard craftCost > 0 else {
            return 0
        }

        return Double(profit) / Double(craftCost) * 100
    }
}
