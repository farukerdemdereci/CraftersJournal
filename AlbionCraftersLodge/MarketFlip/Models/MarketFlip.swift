//
//  MarketFlip.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 19.10.2026.
//

import Foundation


struct MarketFlip: Identifiable {

    // MARK: - Item

    let itemID: Int
    let uniqueName: String

    let quality: Int


    // MARK: - Buy / Source

    let buyCityID: Int
    let buyPrice: Int
    let buyPriceUpdatedAt: Date


    // MARK: - Sell / Target

    let sellCityID: Int
    let sellPrice: Int
    let sellPriceUpdatedAt: Date


    // MARK: - Result

    let marketUpdatedAt: Date

    let profit: Int
    let profitMargin: Double

    let calculatedAt: Date


    // MARK: - Identifiable

    var id: String {
        "\(itemID)-\(quality)"
    }


    // MARK: - City Names

    var buyCityName: String {
        cityName(
            for: buyCityID
        )
    }


    var sellCityName: String {
        cityName(
            for: sellCityID
        )
    }


    // MARK: - Private Methods

    private func cityName(
        for cityID: Int
    ) -> String {

        switch cityID {

        case 1:
            return "Lymhurst"

        case 2:
            return "Bridgewatch"

        case 3:
            return "Martlock"

        case 4:
            return "Thetford"

        case 5:
            return "Fort Sterling"

        case 6:
            return "Brecilien"

        case 7:
            return "Caerleon"

        case 8:
            return "Black Market"

        default:
            return "Unknown"
        }
    }
}
