//
//  EstimatedSalePriceMapper.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 27.11.2026.
//

import Foundation

enum EstimatedSalePriceMapper {

    static func map(
        from saleSnapshot: OpportunitySaleSnapshot?
    ) -> EstimatedSalePrice {
        guard let saleSnapshot else {
            return EstimatedSalePrice(
                price: nil,
                city: nil,
                prices: [],
                historyDays: nil
            )
        }

        let prices = saleSnapshot.salePrices.compactMap {
            price -> SaleCityPrice? in

            guard let city = cityName(for: price.cityID) else {
                return nil
            }

            return SaleCityPrice(
                city: city,
                price: price.price
            )
        }

        let saleCity = saleSnapshot.saleCityID.flatMap {
            cityName(for: $0)
        }

        return EstimatedSalePrice(
            price: saleSnapshot.salePrice,
            city: saleCity,
            prices: prices,
            historyDays: saleSnapshot.salePriceHistoryDays
        )
    }

    private static func cityName(for cityID: Int) -> String? {
        switch cityID {
        case 1: return "Lymhurst"
        case 2: return "Bridgewatch"
        case 3: return "Martlock"
        case 4: return "Thetford"
        case 5: return "Fort Sterling"
        case 6: return "Brecilien"
        default: return nil
        }
    }
}
