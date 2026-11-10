//
//  ItemLanguage.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 21.10.2026.
//

import Foundation

enum ItemLanguage: String, CaseIterable, Identifiable {

    case arabic = "AR-SA"
    case german = "DE-DE"
    case english = "EN-US"
    case spanish = "ES-ES"
    case french = "FR-FR"
    case indonesian = "ID-ID"
    case italian = "IT-IT"
    case japanese = "JA-JP"
    case korean = "KO-KR"
    case polish = "PL-PL"
    case portugueseBrazil = "PT-BR"
    case russian = "RU-RU"
    case turkish = "TR-TR"
    case chineseSimplified = "ZH-CN"
    case chineseTraditional = "ZH-TW"

    var id: String {
        rawValue
    }

    var title: String {
        switch self {

        case .arabic:
            return "العربية"

        case .german:
            return "Deutsch"

        case .english:
            return "English"

        case .spanish:
            return "Español"

        case .french:
            return "Français"

        case .indonesian:
            return "Bahasa Indonesia"

        case .italian:
            return "Italiano"

        case .japanese:
            return "日本語"

        case .korean:
            return "한국어"

        case .polish:
            return "Polski"

        case .portugueseBrazil:
            return "Português (Brasil)"

        case .russian:
            return "Русский"

        case .turkish:
            return "Türkçe"

        case .chineseSimplified:
            return "简体中文"

        case .chineseTraditional:
            return "繁體中文"
        }
    }
}
