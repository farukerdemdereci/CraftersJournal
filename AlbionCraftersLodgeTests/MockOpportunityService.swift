//
//  MockOpportunityService.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 5.12.2026.
//

import Foundation
@testable import AlbionCraftersLodge

final class MockOpportunityService: OpportunityServiceProtocol {

    private let versionResult: Result<String?, Error>
    private let dataResult: Result<OpportunityRemoteData, Error>

    private(set) var versionFetchCallCount = 0
    private(set) var dataFetchCallCount = 0

    init(
        versionResult: Result<String?, Error>,
        dataResult: Result<OpportunityRemoteData, Error>
    ) {
        self.versionResult = versionResult
        self.dataResult = dataResult
    }

    func fetchGeneratedAt(
        server: AlbionServer
    ) async throws -> String? {

        versionFetchCallCount += 1
        return try versionResult.get()
    }

    func fetchOpportunityData(
        server: AlbionServer,
        expectedGeneratedAt: String
    ) async throws -> OpportunityRemoteData {

        dataFetchCallCount += 1
        return try dataResult.get()
    }
}
