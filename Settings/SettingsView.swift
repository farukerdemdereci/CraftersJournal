//
//  SettingsView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 21.10.2026.
//

import SwiftUI

struct SettingsView: View {

    // MARK: - Dependencies

    let selectedServer:
        AlbionServer

    let onServerChange:
        (AlbionServer) -> Void


    // MARK: - Storage

    @AppStorage("selectedLanguage")
    private var selectedLanguage =
        AppLanguage.system.rawValue

    @AppStorage("selectedItemLanguage")
    private var selectedItemLanguage =
        ItemLanguage.english.rawValue


    // MARK: - Properties

    private var availableServers:
        [AlbionServer] {

        [
            "Europe",
            "Americas",
            "Asia"
        ]
        .compactMap {

            AlbionServer(
                rawValue:
                    $0
            )
        }
    }


    private var selectedAppLanguage:
        AppLanguage {

        AppLanguage(
            rawValue:
                selectedLanguage
        )
        ?? .system
    }


    private var selectedItemLanguageValue:
        ItemLanguage {

        ItemLanguage(
            rawValue:
                selectedItemLanguage
        )
        ?? .english
    }


    private var versionText:
        String {

        let version =
            Bundle.main
                .object(
                    forInfoDictionaryKey:
                        "CFBundleShortVersionString"
                ) as? String
            ?? "-"


        let build =
            Bundle.main
                .object(
                    forInfoDictionaryKey:
                        "CFBundleVersion"
                ) as? String
            ?? "-"


        return
            "\(version) (\(build))"
    }


    // MARK: - Body

    var body: some View {

        NavigationStack {

            GeometryReader { geometry in

                ZStack {

                    background


                    VStack(
                        spacing: 0
                    ) {

                        header


                        settingsContent
                            .frame(
                                maxWidth:
                                    .infinity,

                                maxHeight:
                                    .infinity,

                                alignment:
                                    .topLeading
                            )
                            .clipped()
                    }
                    .padding(
                        .top,
                        geometry
                            .safeAreaInsets
                            .top
                        + 10
                    )
                }
                .ignoresSafeArea(
                    edges:
                        .top
                )
            }
            .toolbar(
                .hidden,
                for:
                    .navigationBar
            )
        }
    }


    // MARK: - Background

    private var background:
        some View {

        Image(
            "settings"
        )
        .resizable()
        .ignoresSafeArea()
    }


    // MARK: - Header

    private var header:
        some View {

        HStack {

            Text(
                "Settings"
            )
            .font(
                .system(
                    size: 38,
                    weight: .bold,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )


            Spacer()
        }
        .padding(
            .horizontal,
            16
        )
        .padding(
            .top,
            16
        )
        .padding(
            .bottom,
            14
        )
    }


    // MARK: - Settings Content

    private var settingsContent:
        some View {

        ScrollView {

            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                generalSection


                ParchmentDivider()
                    .padding(
                        .horizontal,
                        8
                    )


                dataSourcesSection


                ParchmentDivider()
                    .padding(
                        .horizontal,
                        8
                    )


                dataFreshnessSection


                ParchmentDivider()
                    .padding(
                        .horizontal,
                        8
                    )


                aboutSection


                ParchmentDivider()
                    .padding(
                        .horizontal,
                        8
                    )


                contactSection
            }
            .padding(
                .horizontal,
                16
            )
            .padding(
                .bottom,
                16
            )
        }
        .scrollIndicators(
            .hidden
        )
    }


    // MARK: - General Section

    private var generalSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 6
        ) {

            sectionTitle(
                "General"
            )


            VStack(
                alignment: .leading,
                spacing: 0
            ) {

                // Server

                HStack(
                    spacing: 12
                ) {

                    Image(
                        systemName:
                            "globe"
                    )
                    .frame(
                        width: 22
                    )


                    Text(
                        "Server"
                    )


                    Spacer()


                    Menu {

                        ForEach(
                            availableServers,
                            id:
                                \.rawValue
                        ) { server in

                            Button {

                                guard
                                    server
                                    != selectedServer
                                else {
                                    return
                                }


                                onServerChange(
                                    server
                                )

                            } label: {

                                if
                                    server
                                    == selectedServer
                                {

                                    Label(
                                        server.rawValue,
                                        systemImage:
                                            "checkmark"
                                    )

                                } else {

                                    Text(
                                        verbatim:
                                            server
                                                .rawValue
                                    )
                                }
                            }
                        }

                    } label: {

                        HStack(
                            spacing: 6
                        ) {

                            Text(
                                verbatim:
                                    selectedServer
                                        .rawValue
                            )


                            Image(
                                systemName:
                                    "chevron.up.chevron.down"
                            )
                            .font(
                                .caption2
                            )
                        }
                        .foregroundStyle(
                            AppColors
                                .secondaryTextColor
                        )
                    }
                }
                .frame(
                    minHeight: 44
                )


                settingsDivider


                // App Language

                HStack(
                    spacing: 12
                ) {

                    Image(
                        systemName:
                            "character.bubble"
                    )
                    .frame(
                        width: 22
                    )


                    Text(
                        "App Language"
                    )


                    Spacer()


                    Menu {

                        ForEach(
                            AppLanguage
                                .allCases,
                            id:
                                \.rawValue
                        ) { language in

                            Button {

                                selectedLanguage =
                                    language
                                        .rawValue

                            } label: {

                                if
                                    language
                                        .rawValue
                                    == selectedLanguage
                                {

                                    Label(
                                        language.title,
                                        systemImage:
                                            "checkmark"
                                    )

                                } else {

                                    Text(
                                        verbatim:
                                            language
                                                .title
                                    )
                                }
                            }
                        }

                    } label: {

                        HStack(
                            spacing: 6
                        ) {

                            Text(
                                verbatim:
                                    selectedAppLanguage
                                        .title
                            )


                            Image(
                                systemName:
                                    "chevron.up.chevron.down"
                            )
                            .font(
                                .caption2
                            )
                        }
                        .foregroundStyle(
                            AppColors
                                .secondaryTextColor
                        )
                    }
                }
                .frame(
                    minHeight: 44
                )


                settingsDivider


                // Item Language

                HStack(
                    spacing: 12
                ) {

                    Image(
                        systemName:
                            "textformat.characters"
                    )
                    .frame(
                        width: 22
                    )


                    Text(
                        "Item Language"
                    )


                    Spacer()


                    Menu {

                        ForEach(
                            ItemLanguage
                                .allCases
                        ) { language in

                            Button {

                                selectedItemLanguage =
                                    language
                                        .rawValue

                            } label: {

                                if
                                    language
                                        .rawValue
                                    == selectedItemLanguage
                                {

                                    Label(
                                        language.title,
                                        systemImage:
                                            "checkmark"
                                    )

                                } else {

                                    Text(
                                        verbatim:
                                            language
                                                .title
                                    )
                                }
                            }
                        }

                    } label: {

                        HStack(
                            spacing: 6
                        ) {

                            Text(
                                verbatim:
                                    selectedItemLanguageValue
                                        .title
                            )


                            Image(
                                systemName:
                                    "chevron.up.chevron.down"
                            )
                            .font(
                                .caption2
                            )
                        }
                        .foregroundStyle(
                            AppColors
                                .secondaryTextColor
                        )
                    }
                }
                .frame(
                    minHeight: 44
                )


                settingsDivider


                // App Version

                HStack(
                    spacing: 12
                ) {

                    Image(
                        systemName:
                            "info.circle"
                    )
                    .frame(
                        width: 22
                    )


                    Text(
                        "App Version"
                    )


                    Spacer()


                    Text(
                        verbatim:
                            versionText
                    )
                    .foregroundStyle(
                        AppColors
                            .secondaryTextColor
                    )
                }
                .frame(
                    minHeight: 44
                )
            }
            .font(
                .system(
                    size: 15,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )
            .padding(
                .vertical,
                32
            )
            .padding(
                .horizontal,
                24
            )
            .background {

                Image(
                    "parchment_card"
                )
                .resizable()
            }
            .shadow(
                color:
                    .black.opacity(
                        0.16
                    ),
                radius: 3,
                y: 2
            )
        }
    }


    // MARK: - Data Sources Section

    private var dataSourcesSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 6
        ) {

            sectionTitle(
                "Data Sources"
            )


            VStack(
                alignment: .leading,
                spacing: 18
            ) {

                // Crafter's Journal Backend

                HStack(
                    alignment: .top,
                    spacing: 12
                ) {

                    Image(
                        systemName:
                            "server.rack"
                    )
                    .frame(
                        width: 22
                    )


                    VStack(
                        alignment: .leading,
                        spacing: 5
                    ) {

                        Text(
                            "Crafter's Journal Backend"
                        )
                        .fontWeight(
                            .semibold
                        )
                        .frame(
                            maxWidth:
                                .infinity,
                            alignment:
                                .leading
                        )


                        Text(
                            "Processes market, crafting, opportunity and market flip data used by the app."
                        )
                        .font(
                            .system(
                                size: 13,
                                design: .serif
                            )
                        )
                        .foregroundStyle(
                            AppColors
                                .secondaryTextColor
                        )
                        .multilineTextAlignment(
                            .leading
                        )
                        .frame(
                            maxWidth:
                                .infinity,
                            alignment:
                                .leading
                        )
                    }
                }


                settingsDivider


                // Albion Online Data Project

                Link(
                    destination:
                        URL(
                            string:
                                "https://www.albion-online-data.com"
                        )!
                ) {

                    HStack(
                        alignment: .top,
                        spacing: 12
                    ) {

                        Image(
                            systemName:
                                "externaldrive.connected.to.line.below"
                        )
                        .frame(
                            width: 22
                        )


                        VStack(
                            alignment: .leading,
                            spacing: 5
                        ) {

                            Text(
                                "Albion Online Data Project"
                            )
                            .fontWeight(
                                .semibold
                            )
                            .frame(
                                maxWidth:
                                    .infinity,
                                alignment:
                                    .leading
                            )


                            Text(
                                "Provides community-sourced Albion Online market and historical data."
                            )
                            .font(
                                .system(
                                    size: 13,
                                    design: .serif
                                )
                            )
                            .foregroundStyle(
                                AppColors
                                    .secondaryTextColor
                            )
                            .multilineTextAlignment(
                                .leading
                            )
                            .frame(
                                maxWidth:
                                    .infinity,
                                alignment:
                                    .leading
                            )
                        }


                        Image(
                            systemName:
                                "arrow.up.right.square"
                        )
                        .foregroundStyle(
                            AppColors
                                .secondaryTextColor
                        )
                    }
                }
            }
            .font(
                .system(
                    size: 15,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )
            .padding(
                .vertical,
                32
            )
            .padding(
                .horizontal,
                24
            )
            .background {

                Image(
                    "parchment_card"
                )
                .resizable()
            }
            .shadow(
                color:
                    .black.opacity(
                        0.16
                    ),
                radius: 3,
                y: 2
            )
        }
    }


    // MARK: - Data & Freshness Section

    private var dataFreshnessSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 6
        ) {

            sectionTitle(
                "Data & Freshness"
            )


            VStack(
                alignment: .leading,
                spacing: 10
            ) {

                Text(
                    "Market prices, market history and related calculations are based on data provided by the Albion Online Data Project."
                )


                Text(
                    "Data availability and freshness depend on player-submitted market scans and may vary by server, city and item."
                )


                Text(
                    "Values shown in Crafter's Journal may therefore be delayed, incomplete or temporarily unavailable."
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors
                    .secondaryTextColor
            )
            .frame(
                maxWidth:
                    .infinity,
                alignment:
                    .leading
            )
            .padding(
                .vertical,
                32
            )
            .padding(
                .horizontal,
                24
            )
            .background {

                Image(
                    "parchment_card"
                )
                .resizable()
            }
            .shadow(
                color:
                    .black.opacity(
                        0.16
                    ),
                radius: 3,
                y: 2
            )
        }
    }


    // MARK: - About Section

    private var aboutSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 6
        ) {

            sectionTitle(
                "About"
            )


            VStack(
                alignment: .leading,
                spacing: 12
            ) {

                Text(
                    "Crafter's Journal"
                )
                .font(
                    .system(
                        size: 16,
                        weight: .semibold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )


                Text(
                    "Crafter's Journal is an independent third-party application and is not affiliated with, endorsed by, sponsored by, or otherwise associated with Sandbox Interactive GmbH."
                )


                Text(
                    "Albion Online names, trademarks, artwork and other game assets are the property of their respective owners."
                )


                Text(
                    "Crafting, opportunity and market flip calculations are provided for informational purposes only."
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors
                    .secondaryTextColor
            )
            .frame(
                maxWidth:
                    .infinity,
                alignment:
                    .leading
            )
            .padding(
                .vertical,
                32
            )
            .padding(
                .horizontal,
                24
            )
            .background {

                Image(
                    "parchment_card"
                )
                .resizable()
            }
            .shadow(
                color:
                    .black.opacity(
                        0.16
                    ),
                radius: 3,
                y: 2
            )
        }
    }


    // MARK: - Contact Section

    private var contactSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 6
        ) {

            sectionTitle(
                "Contact"
            )


            VStack(
                alignment: .leading,
                spacing: 5
            ) {

                Text(
                    "Support & Feedback"
                )
                .font(
                    .system(
                        size: 15,
                        weight: .semibold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )


                Link(
                    destination: URL(
                        string: "https://farukerdemdereci.github.io/crafters-journal-support/index.html"
                    )!
                ) {

                    Label(
                        "Support & Feedback",
                        systemImage: "envelope"
                    )
                }
                .font(
                    .system(
                        size: 13,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors
                        .secondaryTextColor
                )
            }
            .frame(
                maxWidth:
                    .infinity,
                alignment:
                    .leading
            )
            .padding(
                .vertical,
                24
            )
            .padding(
                .horizontal,
                24
            )
            .background {

                Image(
                    "daily_bonus_parchment_card"
                )
                .resizable()
            }
            .shadow(
                color:
                    .black.opacity(
                        0.16
                    ),
                radius: 3,
                y: 2
            )
        }
    }


    // MARK: - Section Title

    private func sectionTitle(
        _ title:
            LocalizedStringKey
    ) -> some View {

        Text(
            title
        )
        .font(
            .system(
                size: 20,
                weight: .bold,
                design: .serif
            )
        )
        .foregroundStyle(
            AppColors.textColor
        )
        .padding(
            .horizontal,
            6
        )
    }


    // MARK: - Divider

    private var settingsDivider:
        some View {

        Rectangle()
            .fill(
                AppColors
                    .textColor
                    .opacity(
                        0.14
                    )
            )
            .frame(
                height: 1
            )
    }
}


#if DEBUG

#Preview {

    SettingsView(
        selectedServer:
            .europe,

        onServerChange: {
            _ in
        }
    )
}

#endif
