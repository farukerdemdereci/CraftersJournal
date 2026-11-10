//
//  CraftItem.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 14.10.2026.
//

import Foundation

struct Item: Decodable, Identifiable {
    let uniqueName: String
    let displayName: String
    let tier: Int
    let kind: String
    let category: String

    let twoHanded: Bool?
    let craftOutputAmount: Int?

    let recipes: [Recipe]

    var id: String {
        uniqueName
    }
}

struct Recipe: Decodable {
    let outputAmount: Int?
    let resources: [Resource]
    let enchantments: [Enchanment]
}

struct ResolvedRecipe {
    let resources: [Resource]
    let outputAmount: Int
}

struct Enchanment: Decodable {
    let level: Int
    let outputAmount: Int?
    let resources: [Resource]
}

struct Resource: Decodable {
    let uniqueName: String
    let displayName: String?
    let tier: Int?
    let count: Int
    let isReturnable: Bool
}
