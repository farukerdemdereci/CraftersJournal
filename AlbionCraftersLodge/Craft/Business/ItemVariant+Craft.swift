//
//  ItemVariant+Craft.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 2.10.2026.
//

import Foundation

extension ItemVariant {

    var craftCity: CraftCity? {
        CraftCityBonus.city(for: category)
    }
}
