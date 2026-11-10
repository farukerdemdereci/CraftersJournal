//
//  CraftDetail.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.10.2026.
//

import Foundation

struct CraftDetail: Decodable {
    let returnRate: Double

    let requiredResources: RequiredResources
    let estimatedCraftCost: EstimatedCraftCost
    let estimatedSalePrice: EstimatedSalePrice
}
