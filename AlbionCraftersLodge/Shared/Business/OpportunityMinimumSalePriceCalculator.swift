//
//  MinimumSalePriceCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.09.2026.
//

import Foundation

struct MinimumSalePriceCity: Identifiable {

    let city: String
    let price: Int

    var id: String {
        city
    }
}

struct MinimumSalePriceCalculator {

    func calculateWithFallback(history: [MarketHistoryResponse], locations: [String]) -> (
        price: Int,
        historyDays: Int,
        cityCount: Int,
        quality: ItemQuality
    )? {

        let sevenDayHistory = filterHistory(history, days: 7)
        let sevenDayGoodPrices = cityPrices(history: sevenDayHistory, locations: locations, quality: .good)

        if sevenDayGoodPrices.count >= 2,
           let minimumPrice = sevenDayGoodPrices
            .map(\.price)
            .min() {

            return (
                price: minimumPrice,
                historyDays: 7,
                cityCount: sevenDayGoodPrices.count,
                quality: .good
            )
        }

        let thirtyDayHistory = filterHistory(history, days: 30)
        let thirtyDayGoodPrices = cityPrices(history: thirtyDayHistory, locations: locations, quality: .good)

        if thirtyDayGoodPrices.count >= 2,
           let minimumPrice = thirtyDayGoodPrices
            .map(\.price)
            .min() {

            return (
                price: minimumPrice,
                historyDays: 30,
                cityCount: thirtyDayGoodPrices.count,
                quality: .good
            )
        }

        let thirtyDayNormalPrices = cityPrices(
            history: thirtyDayHistory,
            locations: locations,
            quality: .normal
        )

        if thirtyDayNormalPrices.count >= 3,
           let minimumPrice = thirtyDayNormalPrices
            .map(\.price)
            .min() {

            return (
                price: minimumPrice,
                historyDays: 30,
                cityCount: thirtyDayNormalPrices.count,
                quality: .normal
            )
        }

        return nil
    }

    func cityPrices(
        history: [MarketHistoryResponse],
        locations: [String],
        quality: ItemQuality
    ) -> [MinimumSalePriceCity] {

        locations.compactMap { location -> MinimumSalePriceCity? in

            let cityHistory = history.filter {
                $0.location == location &&
                $0.quality == quality.rawValue
            }

            guard let summary = MarketHistoryAnalyzer.calculateSummary(
                history: cityHistory
            ) else {
                return nil
            }

            return MinimumSalePriceCity(
                city: location,
                price: summary.averagePrice
            )
        }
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
