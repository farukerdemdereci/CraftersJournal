//
//  CraftCostCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 27.11.2026.
//

import Foundation

enum CraftCostCalculator {

    static func calculate(
        resources: [RequiredResource],
        marketData: CraftItemMarketData?
    ) -> EstimatedCraftCost {
        guard let marketData else {
            return EstimatedCraftCost(resources: [], totalCost: nil)
        }

        var resourceCosts: [CraftResourceCost] = []
        var totalCost = 0
        var hasMissingPrice = false

        for resource in resources {
            let unitPrice = marketData.resourcePrices[resource.uniqueName] ?? nil
            let city = marketData.resourceCities[resource.uniqueName] ?? nil
            let totalPrice: Int?

            if let unitPrice {
                let cost = unitPrice * resource.requiredAmount
                totalPrice = cost
                totalCost += cost
            } else {
                totalPrice = nil
                hasMissingPrice = true
            }

            resourceCosts.append(
                CraftResourceCost(
                    uniqueName: resource.uniqueName,
                    unitPrice: unitPrice,
                    totalPrice: totalPrice,
                    city: city
                )
            )
        }

        return EstimatedCraftCost(
            resources: resourceCosts,
            totalCost: hasMissingPrice ? nil : totalCost
        )
    }
}
