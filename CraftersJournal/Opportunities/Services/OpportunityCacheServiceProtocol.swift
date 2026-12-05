//
//  OpportunityCacheServiceProtocol.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.12.2026.
//

import Foundation

protocol OpportunityCacheServiceProtocol: Sendable {

    func saleSnapshot(
        server: AlbionServer,
        itemUniqueName: String
    ) async -> OpportunitySaleSnapshot?

    func load(
        server: AlbionServer
    ) async -> OpportunityCacheEntry?

    func save(
        generatedAt: String,
        rowCount: Int,
        opportunities: [Opportunity],
        itemUniqueNamesByID: [String: String],
        server: AlbionServer
    ) async throws
}
