//
//  ServerSelectionView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 16.10.2026.
//

import Foundation
import SwiftUI

struct ServerSelectionView: View {

    // MARK: - Properties

    let onSelect:
        (AlbionServer) -> Void


    // MARK: - Body

    var body: some View {

        ZStack {

            background


            VStack(
                spacing: 0
            ) {

                Spacer()


                header


                serverList
                    .padding(
                        .top,
                        28
                    )


                footer
                    .padding(
                        .top,
                        22
                    )


                Spacer()
            }
            .padding(
                .horizontal,
                24
            )
            .padding(
                .vertical,
                32
            )
        }
    }


    // MARK: - Background

    private var background:
        some View {

        Image(
            "parchment_empty"
        )
        .resizable()
        .ignoresSafeArea()
    }


    // MARK: - Header

    private var header:
        some View {

        VStack(
            spacing: 10
        ) {

            Text(
                "Select Server"
            )
            .font(
                .system(
                    size: 34,
                    weight: .bold,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )


            Text(
                "Choose the Albion server you play on."
            )
            .font(
                .system(
                    size: 16,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
            .multilineTextAlignment(
                .center
            )
        }
        .frame(
            maxWidth:
                .infinity
        )
    }


    // MARK: - Server List

    private var serverList:
        some View {

        VStack(
            spacing: 14
        ) {

            ForEach(
                AlbionServer.allCases
            ) { server in

                serverButton(
                    server:
                        server
                )
            }
        }
        .padding(
            .horizontal,
            8
        )
    }


    // MARK: - Footer

    private var footer:
        some View {

        HStack(
            spacing: 6
        ) {

            Image(
                systemName:
                    "gearshape"
            )
            .font(
                .system(
                    size: 12,
                    weight: .semibold
                )
            )


            Text(
                "You can change this later in Settings."
            )
            .font(
                .system(
                    size: 13,
                    design: .serif
                )
            )
        }
        .foregroundStyle(
            AppColors
                .secondaryTextColor
        )
        .frame(
            maxWidth:
                .infinity,
            alignment:
                .center
        )
    }


    // MARK: - Server Button

    private func serverButton(
        server:
            AlbionServer
    ) -> some View {

        Button {

            onSelect(
                server
            )

        } label: {

            HStack(
                spacing: 14
            ) {

                serverIcon(
                    server:
                        server
                )


                VStack(
                    alignment: .leading,
                    spacing: 3
                ) {

                    Text(
                        server.title
                    )
                    .font(
                        .system(
                            size: 18,
                            weight: .semibold,
                            design: .serif
                        )
                    )


                    Text(
                        serverSubtitle(
                            server:
                                server
                        )
                    )
                    .font(
                        .system(
                            size: 12,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors
                            .secondaryTextColor
                    )
                }


                Spacer()


                Image(
                    systemName:
                        "chevron.right"
                )
                .font(
                    .system(
                        size: 14,
                        weight: .semibold
                    )
                )
                .foregroundStyle(
                    AppColors
                        .secondaryTextColor
                )
            }
            .foregroundStyle(
                AppColors.textColor
            )
            .padding(
                .horizontal,
                20
            )
            .padding(
                .vertical,
                18
            )
            .frame(
                maxWidth:
                    .infinity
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
                        0.18
                    ),
                radius:
                    3,
                y:
                    2
            )
        }
        .buttonStyle(
            .plain
        )
    }


    // MARK: - Server Icon

    @ViewBuilder
    private func serverIcon(
        server:
            AlbionServer
    ) -> some View {

        ZStack {

            Circle()
                .fill(
                    Color.white
                        .opacity(
                            0.28
                        )
                )
                .frame(
                    width: 38,
                    height: 38
                )


            Image(
                systemName:
                    "globe"
            )
            .font(
                .system(
                    size: 18,
                    weight: .semibold
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )
        }
        .padding(.leading, 4)
    }


    // MARK: - Server Subtitle

    private func serverSubtitle(
        server:
            AlbionServer
    ) -> String {

        switch server.rawValue {

        case "Europe":

            return "Europe region"


        case "Americas":

            return "Americas region"


        case "Asia":

            return "Asia region"


        default:

            return ""
        }
    }
}


#if DEBUG

#Preview {

    ServerSelectionView {
        _ in
    }
}

#endif
