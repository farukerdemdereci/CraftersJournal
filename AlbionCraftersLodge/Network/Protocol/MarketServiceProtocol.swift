//
//  MarketServiceProtocol.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 10.09.2026.
//

import Foundation

protocol MarketServiceProtocol {
    func fetchPrices(for uniqueNames: [String]) async throws -> [MarketPrice]
    func fetchBatch(_ uniqueNames: [String]) async throws -> [MarketPrice]
    func createBatches(from uniqueNames: [String]) -> [[String]]
    func fetchHistory(for itemIDs: [String], locations: [String], qualities: [Int], days: Int) async throws -> [MarketHistoryResponse]
    func fetchDailyProductionBonuses() async throws -> [String]
}
