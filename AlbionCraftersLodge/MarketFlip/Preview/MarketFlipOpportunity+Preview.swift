//
//  MarketFlipOpportunityMock.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.09.2026.
//

import Foundation

extension MarketFlipOpportunity {

    static let preview = MarketFlipOpportunity(
        itemID: "T8_2H_CLAWPAIR",
        displayName: "Elder's Pair of Claws",
        tier: 8,
        enchantment: 0,
        quality: 1,
        buyCity: "Fort Sterling",
        buyPrice: 1_200_000,
        buyPriceDate: Date(
            timeIntervalSinceNow: -3600
        ),
        sellCity: "Black Market",
        sellPrice: 1_500_000,
        sellPriceDate: Date(
            timeIntervalSinceNow: -1800
        ),
        profit: 300_000,
        profitMargin: 25.0
    )
}
