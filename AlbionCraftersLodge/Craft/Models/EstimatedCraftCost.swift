//
//  EstimatedCraftCost.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.10.2026.
//

import Foundation

struct EstimatedCraftCost: Decodable {
    let resources: [CraftResourceCost]
    let totalCost: Int?
}

struct CraftResourceCost: Decodable, Identifiable {
    let uniqueName: String
    let unitPrice: Int?
    let totalPrice: Int?
    let city: String?

    var id: String {
        uniqueName
    }
}
