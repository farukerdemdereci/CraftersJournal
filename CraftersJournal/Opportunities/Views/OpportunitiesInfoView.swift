//
//  OpportunitiesInfoView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 22.10.2026.
//

import Foundation
import SwiftUI

struct OpportunitiesInfoView: View {

    // MARK: - Environment

    @Environment(\.dismiss)
    private var dismiss


    // MARK: - Body

    var body: some View {

        NavigationStack {

            ZStack {

                background


                ScrollView {

                    VStack(
                        alignment: .leading,
                        spacing: 14
                    ) {

                        introSection

                        temporaryWarningSection

                        marketDataSection

                        craftCostSection

                        minimumSalePriceSection

                        cityCoverageSection

                        resourceReturnSection

                        profitSection

                        profitMarginSection

                        liquiditySection

                        beforeYouCraftSection
                    }
                    .padding(
                        .horizontal,
                        16
                    )
                    .padding(
                        .top,
                        12
                    )
                    .padding(
                        .bottom,
                        32
                    )
                }
                .scrollIndicators(
                    .hidden
                )
            }
            .navigationTitle(
                "Opportunities Guide"
            )
            .navigationBarTitleDisplayMode(
                .inline
            )
            .toolbar {

                ToolbarItem(
                    placement: .topBarTrailing
                ) {

                    Button {

                        dismiss()

                    } label: {

                        Image(
                            systemName: "xmark"
                        )
                        .font(
                            .system(
                                size: 16,
                                weight: .semibold
                            )
                        )
                        .foregroundStyle(
                            AppColors.textColor
                        )
                        .frame(
                            width: 32,
                            height: 32
                        )
                        .contentShape(
                            Circle()
                        )
                    }
                    .buttonStyle(
                        .plain
                    )
                    .accessibilityLabel(
                        "Close"
                    )
                }
            }
        }
    }


    // MARK: - Intro Section

    private var introSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 8
        ) {

            Text(
                "How Opportunities Work"
            )
            .font(
                .system(
                    size: 24,
                    weight: .bold,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )


            Text(
                "Opportunity cards combine crafting costs, historical sale prices, resource returns and market activity to estimate potentially profitable crafts."
            )
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
        }
        .padding(
            .horizontal,
            12
        )
        .padding(
            .bottom,
            4
        )
    }


    // MARK: - Temporary Warning Section

    private var temporaryWarningSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 8
        ) {

            Text(
                "Dragon Slayer Item Warning"
            )
            .font(
                .system(
                    size: 17,
                    weight: .bold,
                    design: .serif
                )
            )


            Text(
                "Dragon Slayer items were introduced with a recent update and their market prices may not have stabilized yet."
            )


            Text(
                "Some of these items may currently have unusually high market prices, which can cause the estimated profit shown by Crafter’s Journal to appear higher than expected."
            )


            Text(
                "Please check the current in-game market carefully before crafting or investing a large amount of silver in Dragon Slayer items."
            )
            .fontWeight(
                .semibold
            )
        }
        .font(
            .system(
                size: 13,
                design: .serif
            )
        )
        .foregroundStyle(
            Color.red.opacity(
                0.90
            )
        )
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .padding(
            .vertical,
            12
        )
        .padding(
            .horizontal,
            12
        )
    }


    // MARK: - Market Data Section

    private var marketDataSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            HStack(
                spacing: 8
            ) {

                Image(
                    systemName:
                        "externaldrive.connected.to.line.below"
                )
                .frame(
                    width: 22
                )


                Text(
                    "Market Data"
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
            }
            .foregroundStyle(
                AppColors.textColor
            )


            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(
                    "Crafter’s Journal uses market data provided by the Albion Online Data Project (AODP)."
                )


                Text(
                    "Market prices can change quickly, so the values shown in the app should be treated as estimates rather than guaranteed prices."
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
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


    // MARK: - Craft Cost Section

    private var craftCostSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            HStack(
                spacing: 8
            ) {

                Image(
                    systemName:
                        "hammer"
                )
                .frame(
                    width: 22
                )


                Text(
                    "Craft Cost"
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
            }
            .foregroundStyle(
                AppColors.textColor
            )


            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(
                    "Craft Cost is calculated from Normal-quality market history for every resource required by the recipe."
                )


                Text(
                    "Each resource checks 7, 30 and 60 days, requires at least 2 cities, and uses the cheapest weighted average."
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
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


    // MARK: - Minimum Sale Price Section

    private var minimumSalePriceSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            HStack(
                spacing: 8
            ) {

                Image(
                    systemName:
                        "chart.line.uptrend.xyaxis"
                )
                .frame(
                    width: 22
                )


                Text(
                    "Minimum Sale Price"
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
            }
            .foregroundStyle(
                AppColors.textColor
            )


            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(
                    "Minimum Sale Price is calculated from the item's historical market data."
                )


                bullet(
                    "7-day Good quality is checked first, followed by 30-day Good."
                )


                bullet(
                    "7-day Normal is checked next, followed by 30-day Normal."
                )


                bullet(
                    "60-day Good and then 60-day Normal are the final fallbacks."
                )


                Text(
                    "The first valid bucket needs at least 2 cities; its cheapest city average is displayed."
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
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
                "parchment_card_1"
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


    // MARK: - City Coverage Section

    private var cityCoverageSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            HStack(
                spacing: 8
            ) {

                Image(
                    systemName:
                        "building.2"
                )
                .frame(
                    width: 22
                )


                Text(
                    "City Coverage"
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
            }
            .foregroundStyle(
                AppColors.textColor
            )


            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(
                    "Historical market data is only considered when sufficient data is available across multiple cities."
                )


                Text(
                    "At least 2 cities must contain qualifying market data before a price set is used."
                )


                Text(
                    "This reduces the impact of unusual or unreliable prices coming from a single city."
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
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


    // MARK: - Resource Return Section

    private var resourceReturnSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            HStack(
                spacing: 8
            ) {

                Image(
                    systemName:
                        "arrow.uturn.backward.circle"
                )
                .frame(
                    width: 22
                )


                Text(
                    "Resource Return"
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
            }
            .foregroundStyle(
                AppColors.textColor
            )


            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(
                    "Resource Return Value estimates the market value of returnable recipe resources expected to come back while crafting."
                )


                Text(
                    "Opportunity cards use no Focus or Daily Bonus; a 33% base bonus gives about 24.81% expected return."
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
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


    // MARK: - Profit Section

    private var profitSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            HStack(
                spacing: 8
            ) {

                Image(
                    systemName:
                        "banknote"
                )
                .frame(
                    width: 22
                )


                Text(
                    "Profit"
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
            }
            .foregroundStyle(
                AppColors.textColor
            )


            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(
                    "Estimated profit includes both the result of the sale and the estimated value of returned resources."
                )


                formulaView(
                    "Profit = Sale Value - Craft Cost + Resource Return Value"
                )


                Text(
                    "Because resource returns are included, the displayed profit can be higher than the simple difference between the sale price and the craft cost."
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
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
                "parchment_card_1"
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


    // MARK: - Profit Margin Section

    private var profitMarginSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            HStack(
                spacing: 8
            ) {

                Image(
                    systemName:
                        "percent"
                )
                .frame(
                    width: 22
                )


                Text(
                    "Profit Margin"
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
            }
            .foregroundStyle(
                AppColors.textColor
            )


            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(
                    "Profit Margin shows the estimated profit relative to the Craft Cost."
                )


                Text(
                    "A high profit margin does not necessarily mean that the item sells quickly. Liquidity should also be considered."
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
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


    // MARK: - Liquidity Section

    private var liquiditySection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            HStack(
                spacing: 8
            ) {

                Image(
                    systemName:
                        "drop.fill"
                )
                .frame(
                    width: 22
                )


                Text(
                    "Liquidity"
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
            }
            .foregroundStyle(
                AppColors.textColor
            )


            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(
                    "Liquidity estimates how actively an item is traded on the market."
                )


                Text(
                    "The calculation first uses 7 days of Normal through Excellent quality sales."
                )


                Text(
                    "If that is insufficient, the same calculation falls back to 30 days."
                )


                Text(
                    "Each city-quality needs 3 active days, and all four qualities must qualify for a score."
                )


                VStack(
                    alignment: .leading,
                    spacing: 6
                ) {

                    liquidityRow(
                        "Very Low"
                    )

                    liquidityRow(
                        "Low"
                    )

                    liquidityRow(
                        "Normal"
                    )

                    liquidityRow(
                        "High"
                    )

                    liquidityRow(
                        "Very High"
                    )

                    liquidityRow(
                        "Unknown"
                    )
                }
                .padding(
                    .top,
                    4
                )


                Text(
                    "Unknown means the 7-day and 30-day history could not produce a complete liquidity score."
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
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
                "parchment_card_3"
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


    // MARK: - Before You Craft Section

    private var beforeYouCraftSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            HStack(
                spacing: 8
            ) {

                Image(
                    systemName:
                        "exclamationmark.triangle.fill"
                )
                .frame(
                    width: 22
                )


                Text(
                    "Before You Craft"
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
            }
            .foregroundStyle(
                AppColors.textColor
            )


            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(
                    "Opportunity cards are estimates based on available current and historical market data."
                )


                Text(
                    "An item with high estimated profit but low liquidity may take a long time to sell."
                )
                .fontWeight(
                    .semibold
                )


                Text(
                    "The latest price observed by AODP may also differ from the orders currently available in the game."
                )


                Text(
                    "Before spending a large amount of silver, always check the current in-game prices of the item and its required resources."
                )
                .fontWeight(
                    .semibold
                )
            }
            .font(
                .system(
                    size: 14,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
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
                "parchment_card_1"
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


    // MARK: - Background

    private var background:
        some View {

        Image(
            "parchment_empty"
        )
        .resizable()
        .ignoresSafeArea()
    }


    // MARK: - Bullet Helper

    private func bullet(
        _ text: LocalizedStringKey
    ) -> some View {

        HStack(
            alignment: .top,
            spacing: 8
        ) {

            Text(
                "•"
            )


            Text(
                text
            )
            .fixedSize(
                horizontal: false,
                vertical: true
            )
        }
    }


    // MARK: - Formula Helper

    private func formulaView(
        _ text: LocalizedStringKey
    ) -> some View {

        Text(
            text
        )
        .font(
            .system(
                size: 13,
                weight: .semibold,
                design: .monospaced
            )
        )
        .foregroundStyle(
            AppColors.textColor
        )
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .padding(
            12
        )
        .background {

            RoundedRectangle(
                cornerRadius: 8
            )
            .fill(
                AppColors.textColor
                    .opacity(
                        0.06
                    )
            )
        }
    }


    // MARK: - Liquidity Row Helper

    private func liquidityRow(
        _ title: LocalizedStringKey
    ) -> some View {

        HStack(
            spacing: 8
        ) {

            Circle()
                .fill(
                    AppColors.textColor
                        .opacity(
                            0.45
                        )
                )
                .frame(
                    width: 5,
                    height: 5
                )


            Text(
                title
            )
        }
    }
}


// MARK: - Preview

#if DEBUG

#Preview {

    OpportunitiesInfoView()
}

#endif
