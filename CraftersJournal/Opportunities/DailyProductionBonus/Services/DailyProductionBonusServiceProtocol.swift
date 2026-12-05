//
//  DailyProductionBonusServiceProtocol.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 11.10.2026.
//

import Foundation

protocol DailyProductionBonusServiceProtocol {
    func fetchDailyProductionBonuses(server: AlbionServer) async throws -> [DailyProductionBonus]
}
