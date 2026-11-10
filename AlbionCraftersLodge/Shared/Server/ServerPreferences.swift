//
//  ServerPreferences.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 13.10.2026.
//

import Foundation

final class ServerPreferences {

    static let shared = ServerPreferences()

    private let selectedServerKey = "selectedAlbionServer"

    private init() {
    }

    func selectedServer() -> AlbionServer? {

        guard let rawValue = UserDefaults.standard.string(
            forKey: selectedServerKey
        ) else {
            return nil
        }

        return AlbionServer(rawValue: rawValue)
    }

    func save(server: AlbionServer) {

        UserDefaults.standard.set(
            server.rawValue,
            forKey: selectedServerKey
        )
    }
}
