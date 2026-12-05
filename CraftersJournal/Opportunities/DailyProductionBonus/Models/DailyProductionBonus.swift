//
//  DailyProductionBonus.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

struct DailyProductionBonus: Codable, Identifiable {
    let uniqueName: String
    let name: String
    let bonusPercent: Int

    var id: String {
        uniqueName
    }

    enum CodingKeys: String, CodingKey {
        case uniqueName = "unique_name"
        case name
        case bonusPercent = "bonus_percent"
    }
}
