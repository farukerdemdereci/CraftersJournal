//
//  OpportunityCacheMetadata.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 17.10.2026.
//

import Foundation

struct OpportunityCacheMetadata: Decodable {

    let server: String
    let generatedAt: String
    let rowCount: Int


    enum CodingKeys: String, CodingKey {

        case server

        case generatedAt =
            "generated_at"

        case rowCount =
            "row_count"
    }
}
