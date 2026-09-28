//
//  CityImageResolver.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.09.2026.
//

import Foundation

enum CityImageResolver {

    static func imageName(for city: String) -> String {
        switch city {
        case "Lymhurst":
            return "lymhurst"

        case "Bridgewatch":
            return "bridgewatch"

        case "Martlock":
            return "martlock"

        case "Thetford":
            return "thetford"

        case "Fort Sterling":
            return "fort_sterling"

        case "Brecilien":
            return "brecilien"

        case "Caerleon":
            return "caerleon"

        case "Black Market":
            return "black_market"

        default:
            return "brecilien"
        }
    }
}
