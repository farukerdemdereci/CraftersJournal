//
//  CraftItemMarketData.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.10.2026.
//

import Foundation

struct CraftItemMarketData: Decodable, Sendable {

    let resourcePrices: [String: Int?]
    let resourceCities: [String: String?]

    let salePrice: Int?
    let saleCity: String?
    let salePrices: [SaleCityPrice]
    let salePriceHistoryDays: Int?


    enum CodingKeys: String, CodingKey {

        case resourcePrices =
            "resource_prices"

        case resourceCities =
            "resource_cities"

        case salePrice =
            "sale_price"

        case saleCity =
            "sale_city"

        case salePrices =
            "sale_prices"

        case salePriceHistoryDays =
            "sale_price_history_days"
    }
}


struct SaleCityPrice: Decodable, Sendable, Identifiable {

    let city: String
    let price: Int

    var id: String {
        city
    }
}
