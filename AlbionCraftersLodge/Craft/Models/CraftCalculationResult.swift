//
//  CraftCalculationResult.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.09.2026.
//

import Foundation

struct CraftCalculationResult {
    let quantity: Int
    let returnRate: Double
    let resources: [CraftResourceRequirement]
    let resourceCosts: [CraftResourceCost]

    var totalCraftCost: Int {
        resourceCosts.reduce(0) { result, resource in
            result + resource.totalCost
        }
    }
}

struct CraftResourceRequirement: Identifiable {
    let resourceID: String
    let displayName: String
    let baseAmount: Int
    let requiredAmount: Int

    var id: String {
        resourceID
    }
}
