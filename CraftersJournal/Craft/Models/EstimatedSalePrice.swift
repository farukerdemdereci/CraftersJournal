//
//  EstimatedSalePrice.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.10.2026.
//

import Foundation

struct EstimatedSalePrice: Decodable {

    let price: Double?
    let city: String?
    let prices: [SaleCityPrice]
    let historyDays: Int?
}
