//
//  CraftResourceMarketPrice.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.10.2026.
//

import Foundation

struct CraftResourceMarketPrice: Decodable, Identifiable {
    let uniqueName: String
    let city: String?
    let unitPrice: Int?

    var id: String {
        uniqueName
    }

    enum CodingKeys: String, CodingKey {
        case uniqueName = "unique_name"
        case city
        case unitPrice = "unit_price"
    }
}
