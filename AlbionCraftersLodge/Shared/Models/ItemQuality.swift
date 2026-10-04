//
//  ItemQuality.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 4.09.2026.
//

import Foundation

enum ItemQuality: Int, CaseIterable {

    case normal = 1
    case good = 2
    case outstanding = 3
    case excellent = 4
    case masterpiece = 5

    var name: String {
        switch self {
        case .normal:
            return "Normal"
        case .good:
            return "Good"
        case .outstanding:
            return "Outstanding"
        case .excellent:
            return "Excellent"
        case .masterpiece:
            return "Masterpiece"
        }
    }

    static func name(for value: Int) -> String {
        ItemQuality(rawValue: value)?.name ?? "Unknown"
    }
}
