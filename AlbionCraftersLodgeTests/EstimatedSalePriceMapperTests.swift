//
//  EstimatedSalePriceMapperTests.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 3.12.2026.
//

import Testing
@testable import AlbionCraftersLodge

struct EstimatedSalePriceMapperTests {

    private func makeSnapshot(cityID: Int? = 1) -> OpportunitySaleSnapshot {
        OpportunitySaleSnapshot(
            salePrice: 15000,
            saleCityID: cityID,
            salePriceHistoryDays: 7,
            salePrices: []
        )
    }

    @Test
    func map_whenSnapshotIsNil_returnsEmptySalePrice() {
        let result = EstimatedSalePriceMapper.map(from: nil)

        #expect(result.price == nil)
        #expect(result.city == nil)
        #expect(result.prices.isEmpty)
        #expect(result.historyDays == nil)
    }

    @Test
    func map_whenCityIDIsValid_returnsCorrectCityName() {
        let snapshot = makeSnapshot(cityID: 1)

        let result = EstimatedSalePriceMapper.map(from: snapshot)

        #expect(result.city == "Lymhurst")
        #expect(result.price == 15000)
        #expect(result.historyDays == 7)
    }

    @Test
    func map_whenCityIDIsInvalid_returnsNilCity() {
        let snapshot = makeSnapshot(cityID: 99)

        let result = EstimatedSalePriceMapper.map(from: snapshot)

        #expect(result.city == nil)
        #expect(result.price == 15000)
        #expect(result.historyDays == 7)
    }

    @Test
    func map_whenSalePricesContainInvalidCityID_filtersInvalidPrices() {
        let snapshot = OpportunitySaleSnapshot(
            salePrice: 15000,
            saleCityID: 1,
            salePriceHistoryDays: 7,
            salePrices: [
                .init(cityID: 1, price: 15000),
                .init(cityID: 2, price: 16000),
                .init(cityID: 99, price: 20000)
            ]
        )

        let result = EstimatedSalePriceMapper.map(from: snapshot)

        #expect(result.prices.count == 2)
        #expect(result.prices.first?.city == "Lymhurst")
        #expect(result.prices.first?.price == 15000)
        #expect(result.prices.last?.city == "Bridgewatch")
        #expect(result.prices.last?.price == 16000)
    }

    @Test
    func map_whenSaleCityIDIsNil_returnsNilCity() {
        let snapshot = makeSnapshot(cityID: nil)

        let result = EstimatedSalePriceMapper.map(from: snapshot)

        #expect(result.city == nil)
        #expect(result.price == 15000)
        #expect(result.historyDays == 7)
    }
}
