//
//  ResourceDisplayNameMapper.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 27.09.2026.
//

import Foundation

enum ResourceDisplayNameMapper { //Resource sadece craft tarafında gösteriliyor.

    private static let displayNames: [String: String] = {
        let items = (try? ItemListService().fetchItems()) ?? []

        var displayNames: [String: String] = [:]

        for item in items {
            displayNames[item.uniqueName] = item.displayName ?? item.uniqueName
        }

        return displayNames
    }()

    static func displayName(for resourceID: String) -> String {

        let lookupResourceID = resourceID
            .components(separatedBy: "@")
            .first ?? resourceID

        if let displayName = displayNames[lookupResourceID],
           displayName != lookupResourceID {
            return displayName
        }

        guard let levelRange = lookupResourceID.range(of: "_LEVEL") else {
            return resourceID
        }

        let baseID = String(
            lookupResourceID[..<levelRange.lowerBound]
        )

        let level = String(
            lookupResourceID[levelRange.upperBound...]
        )

        guard let displayName = displayNames[baseID],
              displayName != baseID
        else {
            return resourceID
        }

        let prefix: String

        switch level {
        case "1":
            prefix = "Uncommon"

        case "2":
            prefix = "Rare"

        case "3":
            prefix = "Exceptional"

        case "4":
            prefix = "Pristine"

        default:
            prefix = ""
        }

        guard !prefix.isEmpty else {
            return displayName
        }

        return "\(prefix) \(displayName)"
    }
}
