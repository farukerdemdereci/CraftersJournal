//
//  QualityWeeklySales.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 27.09.2026.
//

import Foundation

struct QualityWeeklySales: Identifiable {

    let quality: ItemQuality
    let amount: Int

    var id: Int {
        quality.rawValue
    }
}
