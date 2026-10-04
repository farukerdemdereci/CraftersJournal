//
//  LiquidityCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.09.2026.
//

import Foundation

struct LiquidityCalculator {

    private let minimumActiveDaysPerCity = 3

    private let requiredQualities: [ItemQuality] = [
        .normal,
        .good,
        .outstanding,
        .excellent
    ]

    func calculate(
        variant: ItemVariant,
        history: [MarketHistoryResponse],
        locations: [String]
    ) -> LiquidityResult {

        for days in [7, 30] {

            let filteredHistory = filterHistory(
                history,
                days: days
            )

            if let result = calculateLiquidity(
                variant: variant,
                history: filteredHistory,
                locations: locations,
                historyDays: days
            ) {
                return result
            }
        }

        return LiquidityResult(
            score: nil,
            level: .unknown,
            qualifyingCityCount: 0,
            historyDays: nil
        )
    }

    private func calculateLiquidity(
        variant: ItemVariant,
        history: [MarketHistoryResponse],
        locations: [String],
        historyDays: Int
    ) -> LiquidityResult? {

        var totalLiquidityScore = 0.0
        var qualifyingQualityCount = 0
        var usedCities: Set<String> = []

        for quality in requiredQualities {

            let qualityHistory = history.filter {
                $0.itemID == variant.uniqueName &&
                $0.quality == quality.rawValue
            }

            var cityDailySales: [Double] = []

            for location in locations {

                let locationHistory = qualityHistory.filter {
                    $0.location == location
                }

                var salesByDay: [String: Int] = [:]

                for response in locationHistory {

                    for point in response.data {

                        guard point.itemCount > 0 else {
                            continue
                        }

                        let day = String(
                            point.timestamp.prefix(10)
                        )

                        salesByDay[day, default: 0] +=
                            point.itemCount
                    }
                }

                let activeDays = salesByDay.count

                guard activeDays >= minimumActiveDaysPerCity else {
                    continue
                }

                let totalObservedSales =
                    salesByDay.values.reduce(0, +)

                let averageDailySales =
                    Double(totalObservedSales) /
                    Double(activeDays)

                cityDailySales.append(
                    averageDailySales
                )

                usedCities.insert(location)
            }

            guard !cityDailySales.isEmpty else {
                continue
            }

            let averageCityDailySales =
                cityDailySales.reduce(0, +) /
                Double(cityDailySales.count)

            let estimatedQualityWeeklySales =
                averageCityDailySales *
                Double(locations.count) *
                7.0

            totalLiquidityScore +=
                estimatedQualityWeeklySales

            qualifyingQualityCount += 1
        }

        guard qualifyingQualityCount == requiredQualities.count else {
            return nil
        }

        return LiquidityResult(
            score: totalLiquidityScore,
            level: LiquidityLevel.from(
                score: totalLiquidityScore
            ),
            qualifyingCityCount: usedCities.count,
            historyDays: historyDays
        )
    }

    private func filterHistory(
        _ history: [MarketHistoryResponse],
        days: Int
    ) -> [MarketHistoryResponse] {

        guard let cutoffDate = Calendar.current.date(
            byAdding: .day,
            value: -days,
            to: Date()
        ) else {
            return history
        }

        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.calendar = Calendar(identifier: .gregorian)

        let cutoffDay = formatter.string(
            from: cutoffDate
        )

        return history.compactMap { response in

            let filteredData = response.data.filter {
                String($0.timestamp.prefix(10)) >= cutoffDay
            }

            guard !filteredData.isEmpty else {
                return nil
            }

            return MarketHistoryResponse(
                location: response.location,
                itemID: response.itemID,
                quality: response.quality,
                data: filteredData
            )
        }
    }
}
