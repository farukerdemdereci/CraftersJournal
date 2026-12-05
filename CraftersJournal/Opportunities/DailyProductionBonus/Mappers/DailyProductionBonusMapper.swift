//
//  DailyProductionBonusMapper.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 17.10.2026.
//

import Foundation

enum DailyProductionBonusMapper {

    static func map(
        uniqueName: String,
        percent: Int
    ) -> DailyProductionBonus {

        DailyProductionBonus(
            uniqueName: uniqueName,
            name: displayName(
                for: uniqueName
            ),
            bonusPercent: percent
        )
    }


    private static func displayName(
        for uniqueName: String
    ) -> String {

        let bonusName =
            uniqueName
                .replacingOccurrences(
                    of: "COMMON_",
                    with: ""
                )
                .replacingOccurrences(
                    of: "RARE_",
                    with: ""
                )


        switch bonusName {

        case "CURSESTAFF":
            return "Cursed Staff"

        case "FIRESTAFF":
            return "Fire Staff"

        case "FROSTSTAFF":
            return "Frost Staff"

        case "HOLYSTAFF":
            return "Holy Staff"

        case "ARCANESTAFF":
            return "Arcane Staff"

        case "NATURESTAFF":
            return "Nature Staff"

        case "SHAPESHIFTERSTAFF":
            return "Shapeshifter Staff"

        case "QUARTERSTAFF":
            return "Quarterstaff"

        default:
            return bonusName
                .replacingOccurrences(
                    of: "_",
                    with: " "
                )
                .lowercased()
                .capitalized
        }
    }
}
