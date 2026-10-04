//
//  LiquidityLevel.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.09.2026.
//

import Foundation

enum OpportunityLiquidityLevel {
    case unknown
    case veryLow
    case low
    case normal
    case high
    case veryHigh

    var title: String {
        switch self {
        case .unknown:
            return "Unknown"
        case .veryLow:
            return "Very Low"
        case .low:
            return "Low"
        case .normal:
            return "Normal"
        case .high:
            return "High"
        case .veryHigh:
            return "Very High"
        }
    }

    static func from(score: Double) -> OpportunityLiquidityLevel {
        if score >= 2100 {
            return .veryHigh
        }

        if score >= 1260 {
            return .high
        }

        if score >= 420 {
            return .normal
        }

        if score >= 210 {
            return .low
        }

        return .veryLow
    }
}
