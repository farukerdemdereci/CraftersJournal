//
//  CraftOpportunityMock.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

import Foundation

extension CraftOpportunity {

    static let mock = CraftOpportunity(
        variant: .mock,
        craftCost: 182_400,
        goodAverageSalePrice: 236_700,
        resourceReturnValue: 40_000,
        liquidity: OpportunityLiquidityResult(
            score: 1_580,
            level: .high,
            qualifyingCityCount: 4,
            historyDays: 7,
        ),
        salePriceHistoryDays: 30,
        salePriceCityCount: 30
    )
}
