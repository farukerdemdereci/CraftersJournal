//
//  MarketFlipSort.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 13.09.2026.
//

import Foundation

enum MarketFlipSort: String {
    case profit
    case recent

    var title: String {
        switch self {
        case .profit:
            return "Profit"

        case .recent:
            return "Recent"
        }
    }
}
