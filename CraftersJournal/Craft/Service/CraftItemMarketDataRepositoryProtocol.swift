//
//  CraftItemMarketDataRepositoryProtocol.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.12.2026.
//

import Foundation

protocol CraftItemMarketDataRepositoryProtocol {

    func fetchMarketData(server: String, itemUniqueName: String, resourceUniqueNames: [String]) async throws -> CraftItemMarketData
}
