//
//  OpportunityRepositoryProtocol.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.12.2026.
//

import Foundation

protocol OpportunityRepositoryProtocol {
    func getOpportunities(server: AlbionServer) async throws -> OpportunityRepositoryData
}
