//
//  MockCraftItemMarketDataRepository.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 5.12.2026.
//

import Foundation
@testable import AlbionCraftersLodge

struct MockCraftItemMarketDataRepository: CraftItemMarketDataRepositoryProtocol {

    let result: Result<CraftItemMarketData, Error>

    func fetchMarketData(
        server: String,
        itemUniqueName: String,
        resourceUniqueNames: [String]
    ) async throws -> CraftItemMarketData {
        try result.get()
    }
}
