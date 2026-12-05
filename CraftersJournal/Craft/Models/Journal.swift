//
//  Journal.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 14.10.2026.
//

import Foundation

struct Journal: Decodable, Identifiable {
    let uniqueName: String
    let displayName: String
    let tier: Int
    let category: String
    let validItems: [String]

    var id: String {
        uniqueName
    }
}
