//
//  OpportunityServiceProtocol.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.12.2026.
//

import Foundation

protocol OpportunityServiceProtocol {

    func fetchGeneratedAt(
        server: AlbionServer
    ) async throws -> String?

    func fetchOpportunityData(
        server: AlbionServer,
        expectedGeneratedAt: String
    ) async throws -> OpportunityRemoteData
}
