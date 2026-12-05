//
//  MockOpportunityRepository.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 5.12.2026.
//

import Foundation
@testable import AlbionCraftersLodge

struct MockOpportunityRepository: OpportunityRepositoryProtocol {

    let result: Result<OpportunityRepositoryData, Error>

    func getOpportunities(
        server: AlbionServer
    ) async throws -> OpportunityRepositoryData {
        try result.get()
    }
}
