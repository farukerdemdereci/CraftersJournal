//
//  CraftCostCalculatorTests.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 3.12.2026.
//

import Testing
@testable import AlbionCraftersLodge

struct CraftCostCalculatorTests {
    private func makeResource(uniqueName: String, amount: Int) -> RequiredResource {
        RequiredResource(
            uniqueName: uniqueName,
            displayName: nil,
            tier: nil,
            baseAmount: amount,
            requiredAmount: amount,
            isReturnable: true
        )
    }
    
    private func makeMarketData(prices: [String: Int?], cities: [String: String?] = [:]) -> CraftItemMarketData {
        CraftItemMarketData(
            resourcePrices: prices,
            resourceCities: cities,
            salePrice: nil,
            saleCity: nil,
            salePrices: [],
            salePriceHistoryDays: nil
        )
    }

    @Test
    func calculate_whenMarketDataIsNil_returnsEmptyCost() {
        let resources: [RequiredResource] = []
        
        let result = CraftCostCalculator.calculate(
            resources: resources, marketData: nil)
        
        #expect(result.totalCost == nil)
        #expect(result.resources.isEmpty)
    }

    @Test
    func calculate_whenAllPricesAreAvailable_returnsTotalCost() {
        let resources = [
            makeResource(uniqueName: "leather", amount: 10),
            makeResource(uniqueName: "cloth", amount: 5)
        ]
        
        let marketData = makeMarketData(
            prices: ["leather": 100, "cloth": 200]
        )
        
        let result = CraftCostCalculator.calculate(
            resources: resources,
            marketData: marketData
        )
        
        #expect(result.totalCost == 2000)
        #expect(result.resources.count == 2)
        #expect(result.resources.first?.totalPrice == 1000)
        #expect(result.resources.last?.totalPrice == 1000)
    }
    
    @Test
    func calculate_whenResourcePriceIsMissing_returnsNilTotalCost() {
        let resources = [
            makeResource(uniqueName: "leather", amount: 10),
            makeResource(uniqueName: "cloth", amount: 5)
        ]

        let marketData = makeMarketData(
            prices: ["leather": 100, "cloth": nil]
        )
        
        let result = CraftCostCalculator.calculate(
            resources: resources,
            marketData: marketData
        )
        
        #expect(result.totalCost == nil)
        #expect(result.resources.count == 2)
        #expect(result.resources.first?.totalPrice == 1000)
        #expect(result.resources.last?.unitPrice == nil)
        #expect(result.resources.last?.totalPrice == nil)
    }
    
    @Test
    func calculate_whenResourcesAreEmpty_returnsZeroTotalCost() {
        let resources: [RequiredResource] = []
        let marketData = makeMarketData(prices: [:])
        
        let result = CraftCostCalculator.calculate(
            resources: resources,
            marketData: marketData
        )
        
        #expect(result.resources.isEmpty)
        #expect(result.totalCost == 0)
    }
    
    @Test
    func calculate_whenCityIsMissing_stillReturnsTotalCost() {
        let resources = [
            makeResource(uniqueName: "leather", amount: 10)
        ]

        let marketData = makeMarketData(
            prices: ["leather": 100]
        )

        let result = CraftCostCalculator.calculate(
            resources: resources,
            marketData: marketData
        )

        #expect(result.totalCost == 1000)
        #expect(result.resources.count == 1)
        #expect(result.resources.first?.city == nil)
        #expect(result.resources.first?.totalPrice == 1000)
    }
}
