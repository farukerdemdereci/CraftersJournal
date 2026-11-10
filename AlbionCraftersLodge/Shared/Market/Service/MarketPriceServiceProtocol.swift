//
//  MarketPriceServiceProtocol.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

protocol MarketPriceServiceProtocol {

    func fetchLastKnownPrices(
        server: AlbionServer
    ) async throws -> [MarketPriceLastKnown]


    func fetchLowestResourcePrices(
        server: AlbionServer,
        itemIDs: [String]
    ) async throws -> [MarketPriceLastKnown]
}
