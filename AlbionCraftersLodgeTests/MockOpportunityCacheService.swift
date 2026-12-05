//
//  MockOpportunityCacheService.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 5.12.2026.
//

import Foundation
@testable import AlbionCraftersLodge

@MainActor
final class MockOpportunityCacheService: OpportunityCacheServiceProtocol {

    // MARK: - Properties

    private let snapshot: OpportunitySaleSnapshot?
    private var entry: OpportunityCacheEntry?

    private(set) var loadCallCount = 0
    private(set) var saveCallCount = 0

    var saveError: Error?

    // MARK: - Init

    init(
        snapshot: OpportunitySaleSnapshot? = nil,
        entry: OpportunityCacheEntry? = nil
    ) {
        self.snapshot = snapshot
        self.entry = entry
    }

    // MARK: - Sale Snapshot

    func saleSnapshot(
        server: AlbionServer,
        itemUniqueName: String
    ) async -> OpportunitySaleSnapshot? {
        snapshot
    }

    // MARK: - Load

    func load(
        server: AlbionServer
    ) async -> OpportunityCacheEntry? {

        loadCallCount += 1

        return entry
    }

    // MARK: - Save

    func save(
        generatedAt: String,
        rowCount: Int,
        opportunities: [Opportunity],
        itemUniqueNamesByID: [String: String],
        server: AlbionServer
    ) async throws {

        saveCallCount += 1

        if let saveError {
            throw saveError
        }

        entry = OpportunityCacheEntry(
            generatedAt: generatedAt,
            rowCount: rowCount,
            opportunities: opportunities,
            itemUniqueNamesByID: itemUniqueNamesByID
        )
    }
}
