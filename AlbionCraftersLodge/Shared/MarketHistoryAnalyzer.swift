//
//  MarketHistoryAnalyzer.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 27.09.2026.
//

import Foundation

enum MarketHistoryAnalyzer {

    static func calculateSummary(
        history: [MarketHistoryResponse]
    ) -> MarketHistorySummary? {

        let validPoints = history
            .flatMap {
                $0.data
            }
            .filter {
                $0.itemCount > 0 &&
                $0.averagePrice > 0
            }

        guard !validPoints.isEmpty else {
            return nil
        }

        let totalSales = validPoints.reduce(Int64(0)) { result, point in
            result + Int64(point.itemCount)
        }

        guard totalSales > 0 else {
            return nil
        }

        let totalWeightedPrice = validPoints.reduce(Int64(0)) { result, point in
            result +
            (
                Int64(point.averagePrice) *
                Int64(point.itemCount)
            )
        }

        let averagePrice =
            Int(totalWeightedPrice / totalSales)

        return MarketHistorySummary(
            averagePrice: averagePrice,
            totalSales: Int(totalSales)
        )
    }
}

struct MarketHistorySummary {
    let averagePrice: Int
    let totalSales: Int
}
