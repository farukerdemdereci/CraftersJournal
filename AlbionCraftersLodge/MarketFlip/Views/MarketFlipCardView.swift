//
//  MarketFlipCardView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.09.2026.
//

import Foundation
import SwiftUI

struct MarketFlipCardView: View {

    // MARK: - Properties

    private let opportunity: MarketFlipOpportunity

    @AppStorage("selectedItemLanguage")
    private var selectedItemLanguage =
        ItemLanguage.english.rawValue


    // MARK: - Init

    init(
        opportunity: MarketFlipOpportunity
    ) {
        self.opportunity = opportunity
    }


    // MARK: - Body

    var body: some View {

        VStack(
            alignment: .center,
            spacing: 8
        ) {

            cardHeader

            ParchmentDivider()
                .padding(.horizontal, 10)
                .padding(.bottom, 6)

            marketRoute
        }
        .frame(
            maxWidth: .infinity
        )
        .padding(
            .horizontal,
            16
        )
        .padding(
            .vertical,
            28
        )
        .background {
            cardBackground
        }
        .shadow(
            color: .black.opacity(0.20),
            radius: 4,
            y: 3
        )
    }


    // MARK: - Computed Properties

    private var localizedDisplayName: String {

        ItemLocalizationService
            .shared
            .displayName(
                uniqueName:
                    opportunity.itemID,
                languageCode:
                    selectedItemLanguage,
                fallback:
                    opportunity.displayName
            )
    }


    // MARK: - Views

    private var cardHeader: some View {

        HStack(
            spacing: 6
        ) {

            AlbionItemImageView(
                uniqueName:
                    opportunity.itemID,
                size: 70
            )
            .padding(
                .leading,
                16
            )


            VStack(
                alignment: .leading,
                spacing: 4
            ) {

                // Item Language
                Text(
                    verbatim:
                        localizedDisplayName
                )
                .font(
                    .system(
                        size: 14,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )
                .lineLimit(1)
                .minimumScaleFactor(
                    0.70
                )


                // App Language
                Text(
                    qualityName(
                        opportunity.quality
                    )
                )
                .font(
                    .caption
                )
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )
            }


            Spacer()


            VStack(
                alignment: .trailing,
                spacing: 4
            ) {

                // Data
                Text(
                    verbatim:
                        formatProfit(
                            opportunity.profit
                        )
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.profitColor
                )


                // Data
                Text(
                    verbatim:
                        String(
                            format: "%.1f%%",
                            opportunity.profitMargin
                        )
                )
                .font(
                    .caption
                )
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )
            }
            .padding(
                .trailing,
                16
            )
        }
    }


    private var marketRoute: some View {

        HStack(
            alignment: .center,
            spacing: 4
        ) {

            marketSide(
                title:
                    "BUY FROM SELL ORDER",
                city:
                    opportunity.buyCity,
                price:
                    opportunity.buyPrice,
                date:
                    opportunity.buyPriceDate,
                alignment:
                    .leading
            )
            .padding(
                .leading
            )


            Image(
                systemName:
                    "arrow.right"
            )
            .font(
                .system(
                    size: 19,
                    weight: .medium
                )
            )
            .foregroundStyle(
                AppColors
                    .secondaryTextColor
                    .opacity(0.72)
            )
            .frame(
                width: 18
            )


            marketSide(
                title:
                    "SELL TO BUY ORDER",
                city:
                    opportunity.sellCity,
                price:
                    opportunity.sellPrice,
                date:
                    opportunity.sellPriceDate,
                alignment:
                    .trailing
            )
            .padding(
                .trailing
            )
        }
    }


    private var cardBackground: some View {

        Image(
            "parchment_card"
        )
        .resizable()
    }


    // MARK: - Private Methods

    private func marketSide(
        title: LocalizedStringKey,
        city: String,
        price: Int,
        date: Date?,
        alignment: HorizontalAlignment
    ) -> some View {

        VStack(
            alignment: alignment,
            spacing: 8
        ) {

            // App Language
            Text(
                title
            )
            .font(
                .system(
                    size: 10,
                    weight: .bold,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
            .lineLimit(1)
            .minimumScaleFactor(
                0.70
            )
            .frame(
                maxWidth: .infinity,
                alignment:
                    alignment == .leading
                        ? .leading
                        : .trailing
            )


            HStack(
                spacing: 6
            ) {

                if alignment == .trailing {

                    Spacer(
                        minLength: 0
                    )
                }


                Image(
                    CityImageResolver
                        .imageName(
                            for: city
                        )
                )
                .resizable()
                .scaledToFit()
                .frame(
                    width: 44,
                    height: 44
                )


                VStack(
                    alignment: .leading,
                    spacing: 4
                ) {

                    // Backend data
                    Text(
                        verbatim:
                            city
                    )
                    .font(
                        .system(
                            size: 12,
                            weight: .bold,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors.textColor
                    )
                    .lineLimit(1)


                    HStack(
                        spacing: 4
                    ) {

                        Image(
                            "silver"
                        )
                        .resizable()
                        .scaledToFit()
                        .frame(
                            width: 13,
                            height: 13
                        )


                        Text(
                            verbatim:
                                formatNumber(
                                    price
                                )
                        )
                        .font(
                            .system(
                                size: 15,
                                weight: .medium,
                                design: .serif
                            )
                        )
                        .monospacedDigit()
                        .foregroundStyle(
                            AppColors.secondaryTextColor
                        )
                        .lineLimit(1)
                        .minimumScaleFactor(
                            0.85
                        )
                    }


                    // App Language
                    Label(
                        MarketDateFormatter
                            .timeAgo(
                                from: date
                            ),
                        systemImage:
                            "clock"
                    )
                    .font(
                        .caption2
                    )
                    .foregroundStyle(
                        AppColors.secondaryTextColor
                    )
                }


                if alignment == .leading {

                    Spacer(
                        minLength: 1
                    )
                }
            }
        }
        .frame(
            maxWidth: .infinity,
            alignment:
                alignment == .leading
                    ? .leading
                    : .trailing
        )
    }


    private func qualityName(
        _ quality: Int
    ) -> LocalizedStringKey {

        switch quality {

        case 1:
            return "Normal"

        case 2:
            return "Good"

        case 3:
            return "Outstanding"

        case 4:
            return "Excellent"

        case 5:
            return "Masterpiece"

        default:
            return "Unknown"
        }
    }


    private func formatProfit(
        _ value: Int
    ) -> String {

        let sign =
            value >= 0
                ? "+"
                : ""

        return
            "\(sign)\(formatNumber(value))"
    }


    private func formatNumber(
        _ value: Int
    ) -> String {

        value.formatted(
            .number
                .grouping(
                    .automatic
                )
        )
    }
}


#if DEBUG

#Preview {

    MarketFlipCardView(
        opportunity:
            .preview
    )
}

#endif
