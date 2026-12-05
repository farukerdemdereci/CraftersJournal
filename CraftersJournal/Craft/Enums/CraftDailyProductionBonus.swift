//
//  DailyProductionBonus.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.09.2026.
//

import Foundation

enum CraftDailyProductionBonus: Int, CaseIterable, Identifiable {
    case none = 0
    case ten = 10
    case twenty = 20

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .none: return "None"
        case .ten: return "+10%"
        case .twenty: return "+20%"
        }
    }
}
