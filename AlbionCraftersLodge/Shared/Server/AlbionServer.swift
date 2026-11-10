//
//  AlbionServer.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 13.10.2026.
//

import Foundation

enum AlbionServer: String, CaseIterable, Identifiable {

    case europe = "Europe"
    case americas = "Americas"
    case asia = "Asia"

    var id: String {
        rawValue
    }

    var title: String {
        switch self {
        case .europe:
            return "Europe"

        case .americas:
            return "Americas"

        case .asia:
            return "Asia"
        }
    }

    var subtitle: String {
        switch self {
        case .europe:
            return "Europe Server"

        case .americas:
            return "Americas Server"

        case .asia:
            return "Asia Server"
        }
    }

    var icon: String {
        switch self {
        case .europe:
            return "🌍"

        case .americas:
            return "🌎"

        case .asia:
            return "🌏"
        }
    }

    var apiRegion: String {
        switch self {
        case .europe:
            return "europe"

        case .americas:
            return "west"

        case .asia:
            return "east"
        }
    }

    var apiBaseURL: String {
        "https://\(apiRegion).albion-online-data.com"
    }

    var festivitiesURL: String {
        "\(apiBaseURL)/api/v2/stats/festivities"
    }
}
