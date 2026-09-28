//
//  OpportunityCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 10.09.2026.
//

import Foundation

struct OpportunityCalculator {

    private let craftCostCalculator = CraftCostCalculator()

    func calculate(
        variants: [ItemVariant],
        selectedCategories: Set<String>,
        itemHistory: [MarketHistoryResponse],
        resourceAveragePrices: [String: Int]
    ) -> [CraftOpportunity] {

        var result: [CraftOpportunity] = []

        let historyByItemID = Dictionary(
            grouping: itemHistory,
            by: \.itemID
        )

        for variant in variants {

            if !selectedCategories.isEmpty &&
                !selectedCategories.contains(variant.category) {
                continue
            }

            let variantHistory = historyByItemID[
                variant.uniqueName
            ] ?? []

            let historyByQuality = Dictionary(
                grouping: variantHistory,
                by: \.quality
            )

            let goodHistory = historyByQuality[
                ItemQuality.good.rawValue
            ] ?? []

            guard let craftResult = craftCostCalculator.calculate(
                for: variant, isFocusEnabled: false,
                resourceAveragePrices: resourceAveragePrices
            ),
            let goodSummary = MarketHistoryAnalyzer.calculateSummary(
                history: goodHistory
            ) else {
                continue
            }

            let weeklySalesByQuality = createWeeklySales(
                from: historyByQuality
            )

            let opportunity = CraftOpportunity(
                variant: variant,
                craftCost: craftResult.cost,
                goodAverageSalePrice: goodSummary.averagePrice,
                weeklySalesByQuality: weeklySalesByQuality
            )

            result.append(opportunity)
        }

        return result
    }

    private func createWeeklySales(
        from historyByQuality: [Int: [MarketHistoryResponse]]
    ) -> [QualityWeeklySales] {

        let qualities: [ItemQuality] = [
            .normal,
            .good,
            .outstanding,
            .excellent,
            .masterpiece
        ]

        return qualities.map { quality in

            let qualityHistory = historyByQuality[
                quality.rawValue
            ] ?? []

            let totalSales = MarketHistoryAnalyzer.calculateSummary(
                history: qualityHistory
            )?.totalSales ?? 0

            return QualityWeeklySales(
                quality: quality,
                amount: totalSales
            )
        }
    }
}
