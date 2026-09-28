//
//  MarketDateFormatter.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 4.09.2026.
//

import Foundation

enum MarketDateFormatter {

    static func timeAgo(
        from dateString: String
    ) -> String {

        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        formatter.locale = Locale(
            identifier: "en_US_POSIX"
        )
        formatter.timeZone = TimeZone(
            secondsFromGMT: 0
        )

        guard let date =
                formatter.date(
                    from: dateString
                ) else {
            return "Bilinmiyor"
        }

        let minutes = Int(
            Date().timeIntervalSince(date) / 60
        )

        if minutes < 1 {
            return "Just now"
        }

        if minutes < 60 {
            return "\(minutes) min(s) ago"
        }

        let hours = minutes / 60

        if hours < 24 {
            return "\(hours) hour(s) ago"
        }

        let days = hours / 24

        return "\(days) day(s) ago"
    }
}
