//
//  APIConstants.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.08.2026.
//

import Foundation

enum APIConstants {
    static let baseURL = "https://europe.albion-online-data.com/api/v2/stats/prices/"
    static let historyBaseURL = "https://europe.albion-online-data.com/api/v2/stats/history/"
    static let priceSuffix = ".json?qualities=1,2,3,4,5"
    static let festivitiesURL = "https://europe.albion-online-data.com/api/v2/stats/festivities"
    static let maxURLLength = 4096
}
