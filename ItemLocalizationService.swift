//
//  ItemLocalizationService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 21.10.2026.
//

import Foundation

final class ItemLocalizationService {

    static let shared =
        ItemLocalizationService()

    private var localizedNamesByUniqueName:
        [String: [String: String]] = [:]

    private var localizedNamesByEnglishName:
        [String: [String: String]] = [:]

    private(set) var availableLanguages:
        [String] = []

    private init() {
        load()
    }

    // MARK: - Unique Name Lookup

    func displayName(
        uniqueName: String,
        languageCode: String,
        fallback: String
    ) -> String {

        var candidates: [String] = [
            uniqueName
        ]

        // Örnek:
        // T4_METALBAR_LEVEL2
        // ->
        // T4_METALBAR_LEVEL2@2

        let levelString =
            String(
                uniqueName.suffix(1)
            )

        if uniqueName.range(
            of: #"_LEVEL[1-4]$"#,
            options: .regularExpression
        ) != nil {

            candidates.append(
                "\(uniqueName)@\(levelString)"
            )
        }

        // Ters durum için:
        // T4_METALBAR_LEVEL2@2
        // ->
        // T4_METALBAR_LEVEL2

        if let atIndex =
            uniqueName.lastIndex(
                of: "@"
            ) {

            candidates.append(
                String(
                    uniqueName[..<atIndex]
                )
            )
        }

        for candidate in candidates {

            guard
                let names =
                    localizedNamesByUniqueName[
                        candidate
                    ]
            else {
                continue
            }

            return localizedName(
                from: names,
                languageCode:
                    languageCode,
                fallback:
                    fallback
            )
        }

        return fallback
    }

    // MARK: - English Display Name Lookup

    func displayName(
        englishName: String,
        languageCode: String
    ) -> String {

        let key =
            normalized(
                englishName
            )

        guard
            let names =
                localizedNamesByEnglishName[
                    key
                ]
        else {
            return englishName
        }

        return localizedName(
            from: names,
            languageCode: languageCode,
            fallback: englishName
        )
    }

    // MARK: - Private

    private func localizedName(
        from names: [String: String],
        languageCode: String,
        fallback: String
    ) -> String {

        if let localized =
            names[languageCode]?
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                ),
           !localized.isEmpty {

            return localized
        }

        if let english =
            names["EN-US"]?
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                ),
           !english.isEmpty {

            return english
        }

        return fallback
    }

    private func load() {

        guard
            let url =
                Bundle.main.url(
                    forResource:
                        "language_items",
                    withExtension:
                        "json"
                )
        else {
            print(
                "items_language.json not found in bundle"
            )

            return
        }

        do {

            let data =
                try Data(
                    contentsOf: url
                )

            let items =
                try JSONDecoder()
                    .decode(
                        [LocalizedItem].self,
                        from: data
                    )

            var uniqueNameResult:
                [String: [String: String]] = [:]

            var englishNameResult:
                [String: [String: String]] = [:]

            var languages =
                Set<String>()

            for item in items {

                guard
                    let names =
                        item.localizedNames,
                    !names.isEmpty
                else {
                    continue
                }

                uniqueNameResult[
                    item.uniqueName
                ] = names

                for language in names.keys {

                    languages.insert(
                        language
                    )
                }

                guard
                    let englishName =
                        names["EN-US"]?
                            .trimmingCharacters(
                                in: .whitespacesAndNewlines
                            ),
                    !englishName.isEmpty
                else {
                    continue
                }

                let englishKey =
                    normalized(
                        englishName
                    )

                if englishNameResult[
                    englishKey
                ] == nil {

                    englishNameResult[
                        englishKey
                    ] = names
                }
            }

            localizedNamesByUniqueName =
                uniqueNameResult

            localizedNamesByEnglishName =
                englishNameResult

            availableLanguages =
                languages.sorted()

        } catch {

            print(
                "Failed to load item localizations:",
                error
            )
        }
    }

    private func normalized(
        _ value: String
    ) -> String {

        value
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .folding(
                options: [
                    .caseInsensitive,
                    .diacriticInsensitive
                ],
                locale: Locale(
                    identifier: "en_US"
                )
            )
            .lowercased()
    }
}

private struct LocalizedItem:
    Decodable {

    let uniqueName:
        String

    let localizedNames:
        [String: String]?

    enum CodingKeys:
        String,
        CodingKey {

        case uniqueName =
            "UniqueName"

        case localizedNames =
            "LocalizedNames"
    }
}
