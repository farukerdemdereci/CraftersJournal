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
        weeklySalesByQuality: [
            QualityWeeklySales(
                quality: .normal,
                amount: 18
            ),
            QualityWeeklySales(
                quality: .good,
                amount: 92
            ),
            QualityWeeklySales(
                quality: .outstanding,
                amount: 27
            ),
            QualityWeeklySales(
                quality: .excellent,
                amount: 5
            ),
            QualityWeeklySales(
                quality: .masterpiece,
                amount: 1
            )
        ]
    )
}
