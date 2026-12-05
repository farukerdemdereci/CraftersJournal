//
//  MarketHistoryServiceProtocol.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

protocol MarketHistoryServiceProtocol {
    func fetchVersion(server: AlbionServer) async throws -> String
    func fetchHistories(server: AlbionServer) async throws -> [MarketHistory]
}
