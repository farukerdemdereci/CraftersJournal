//
//  MockDailyProductionBonusService.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 5.12.2026.
//

import Foundation
@testable import AlbionCraftersLodge

struct MockDailyProductionBonusService: DailyProductionBonusServiceProtocol {

    let result: Result<[DailyProductionBonus], Error>

    func fetchDailyProductionBonuses(
        server: AlbionServer
    ) async throws -> [DailyProductionBonus] {
        try result.get()
    }
}
