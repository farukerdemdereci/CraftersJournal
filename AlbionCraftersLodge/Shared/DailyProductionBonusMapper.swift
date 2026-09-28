//
//  DailyProductionBonusMapper.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

import Foundation

enum DailyProductionBonusMapper {

    static func bonus(
        for uniqueName: String
    ) -> DailyProductionBonus? {

        if uniqueName.hasPrefix("COMMON_") {
            return .ten
        }

        if uniqueName.hasPrefix("RARE_") {
            return .twenty
        }

        return nil
    }
}
