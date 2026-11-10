//
//  AppLanguage.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 21.10.2026.
//

import Foundation

enum AppLanguage: String, CaseIterable, Identifiable {

    case system

    case english
    case german
    case french
    case russian
    case polish
    case spanish
    case portugueseBrazil
    case italian
    case chineseSimplified
    case korean
    case japanese
    case chineseTraditional
    case indonesian
    case turkish
    case arabic


    var id: String {
        rawValue
    }


    var title: String {

        switch self {

        case .system:
            return "System"

        case .english:
            return "English"

        case .german:
            return "Deutsch"

        case .french:
            return "Français"

        case .russian:
            return "Русский"

        case .polish:
            return "Polski"

        case .spanish:
            return "Español"

        case .portugueseBrazil:
            return "Português (Brasil)"

        case .italian:
            return "Italiano"

        case .chineseSimplified:
            return "简体中文"

        case .korean:
            return "한국어"

        case .japanese:
            return "日本語"

        case .chineseTraditional:
            return "繁體中文"

        case .indonesian:
            return "Bahasa Indonesia"

        case .turkish:
            return "Türkçe"

        case .arabic:
            return "العربية"
        }
    }


    var locale: Locale {

        switch self {

        case .system:
            return .autoupdatingCurrent

        case .english:
            return Locale(identifier: "en")

        case .german:
            return Locale(identifier: "de")

        case .french:
            return Locale(identifier: "fr")

        case .russian:
            return Locale(identifier: "ru")

        case .polish:
            return Locale(identifier: "pl")

        case .spanish:
            return Locale(identifier: "es")

        case .portugueseBrazil:
            return Locale(identifier: "pt-BR")

        case .italian:
            return Locale(identifier: "it")

        case .chineseSimplified:
            return Locale(identifier: "zh-Hans")

        case .korean:
            return Locale(identifier: "ko")

        case .japanese:
            return Locale(identifier: "ja")

        case .chineseTraditional:
            return Locale(identifier: "zh-Hant")

        case .indonesian:
            return Locale(identifier: "id")

        case .turkish:
            return Locale(identifier: "tr")

        case .arabic:
            return Locale(identifier: "ar")
        }
    }
}
