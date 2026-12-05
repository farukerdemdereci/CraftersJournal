//
//  CraftRequiredResources.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.10.2026.
//

import Foundation

struct RequiredResources: Decodable {
    let resources: [RequiredResource]
}

struct RequiredResource: Decodable, Identifiable {

    let uniqueName: String

    let displayName: String?
    let tier: Int?

    let baseAmount: Int
    let requiredAmount: Int

    let isReturnable: Bool


    var id: String {
        uniqueName
    }
}
