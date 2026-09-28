//
//  CraftResourceCost.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.09.2026.
//

import Foundation

struct CraftResourceCost: Identifiable {
    let resourceID: String
    let displayName: String?
    let requiredAmount: Int
    let city: String
    let unitPrice: Int

    var id: String {
        resourceID
    }

    var totalCost: Int {
        requiredAmount * unitPrice
    }
}
