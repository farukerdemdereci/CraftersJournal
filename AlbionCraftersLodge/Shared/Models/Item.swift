//
//  Item.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 25.08.2026.
//

import Foundation

struct Item: Decodable {
    let uniqueName: String
    let displayName: String?
    let tier: String
    let category: String
    let recipes: [Recipe]
    let enchantments: [Enchantment]?
}

struct Enchantment: Decodable {
    let level: String
    let displayName: String?
    let recipes: [Recipe]
}

struct Recipe: Decodable {
    let resources: [Resource]
}

struct Resource: Decodable {
    let uniqueName: String
    let count: String
    let enchantmentLevel: String?
    let maxReturnAmount: String?
}
