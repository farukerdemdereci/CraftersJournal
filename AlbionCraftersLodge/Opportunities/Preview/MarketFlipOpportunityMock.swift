//
//  MarketFlipOpportunityMock.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.09.2026.
//

import Foundation

extension MarketFlipOpportunity {

    static let mock = MarketFlipOpportunity(
        itemID: "T8_2H_CLAWPAIR",
        displayName: "Elder's Pair of Claws",
        quality: .normal,
        sourceCity: "Fort Sterling",
        sourcePrice: 1_200_000,
        sourceDate: "2026-09-15T12:00:00",
        targetCity: "Black Market",
        targetPrice: 1_500_000,
        targetDate: "2026-09-15T13:00:00"
    )
}
