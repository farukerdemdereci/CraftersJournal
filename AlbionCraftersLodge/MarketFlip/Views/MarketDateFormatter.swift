//
//  MarketDateFormatter.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 4.09.2026.
//

import Foundation
import SwiftUI

enum MarketDateFormatter {

    static func timeAgo(
        from date: Date?
    ) -> LocalizedStringKey {

        guard let date else {
            return "Unknown"
        }

        let minutes =
            max(
                0,
                Int(
                    Date()
                        .timeIntervalSince(date)
                    / 60
                )
            )


        if minutes < 1 {

            return "Just now"
        }


        if minutes < 60 {

            return "\(minutes) min ago"
        }


        let hours =
            minutes / 60


        if hours < 24 {

            if hours == 1 {
                return "1 hour ago"
            }

            return "\(hours) hours ago"
        }


        let days =
            hours / 24


        if days == 1 {
            return "1 day ago"
        }


        return "\(days) days ago"
    }
}
