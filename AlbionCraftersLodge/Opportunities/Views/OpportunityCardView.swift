//
//  CraftOpportunityCardView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

import Foundation
import SwiftUI

struct OpportunityCardView: View {

    // MARK: - Properties

    let opportunity: Opportunity
    let variant: ItemVariant

    @AppStorage("selectedItemLanguage")
    private var selectedItemLanguage =
        ItemLanguage.english.rawValue


    // MARK: - Body

    var body: some View {
        VStack(
            alignment: .leading,
            spacing: 6
        ) {
            cardHeader

            ParchmentDivider()

            priceSection

            ParchmentDivider()

            footerSection
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 24)
        .background {
            cardBackground
        }
        .shadow(
            color: .black.opacity(0.20),
            radius: 3,
            y: 3
        )
    }


    // MARK: - Views

    private var cardHeader: some View {

        HStack(spacing: 8) {

            AlbionItemImageView(
                uniqueName:
                    variant.uniqueName,
                size: 72
            )

            VStack(
                alignment: .leading,
                spacing: 6
            ) {

                // Item Language kullanıyor.
                // App localization'a girmez.
                Text(
                    verbatim:
                        localizedDisplayName
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )
                .lineLimit(1)


                HStack(spacing: 8) {

                    Text(
                        "Tier \(variant.tier)"
                    )

                    if variant.enchantment > 0 {

                        Text("•")

                        Text(
                            "Enchantment \(variant.enchantment)"
                        )
                    }
                }
                .font(
                    .system(
                        size: 13,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )
            }


            Spacer()


            Image(
                systemName:
                    "chevron.right"
            )
            .font(
                .system(
                    size: 16,
                    weight: .semibold
                )
            )
            .foregroundStyle(
                AppColors.textColor
                    .opacity(0.80)
            )
        }
    }


    private var priceSection: some View {

        VStack(spacing: 8) {

            priceRow(
                title: "Craft Cost",
                value:
                    opportunity.craftCost
            )

            priceRow(
                title: "Minimum Sale Price",
                value:
                    opportunity.salePrice
            )


            HStack {

                Text("Profit")
                    .font(
                        .system(
                            size: 15,
                            weight: .medium,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors.textColor
                    )


                Spacer()


                Text(
                    verbatim:
                        formatProfit(
                            opportunity.profit
                        )
                )
                .font(
                    .system(
                        size: 16,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    opportunity.profit >= 0
                        ? AppColors.profitColor
                        : AppColors.lossColor
                )
            }


            infoRow(
                title: "From Sale",
                value:
                    Text(
                        verbatim:
                            formatProfit(
                                opportunity.profit
                                - opportunity
                                    .resourceReturnValue
                            )
                    )
            )


            infoRow(
                title: "From Return",
                value:
                    Text(
                        verbatim:
                            formatProfit(
                                opportunity
                                    .resourceReturnValue
                            )
                    )
            )


            infoRow(
                title: "Margin",
                value:
                    Text(
                        verbatim:
                            String(
                                format: "%.1f%%",
                                opportunity
                                    .profitMargin
                            )
                    )
            )
        }
    }


    private var footerSection: some View {

        VStack(spacing: 8) {

            HStack {

                Text("Liquidity")
                    .font(
                        .system(
                            size: 15,
                            weight: .medium,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors.textColor
                    )


                Spacer()


                Text(
                    opportunity
                        .liquidity
                        .liquidityLevel
                        .titleKey
                )
                .font(
                    .system(
                        size: 16,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    liquidityColor
                )
            }


            if let historyDays =
                opportunity
                    .liquidity
                    .liquidityHistoryDays {

                infoRow(
                    title: "Based on",
                    value:
                        Text(
                            "Last \(historyDays) Days"
                        )
                )
            }
        }
        .padding(
            .horizontal,
            8
        )
    }


    private var cardBackground: some View {

        Image(
            "parchment_card_2"
        )
        .resizable()
    }


    // MARK: - Computed Properties

    private var localizedDisplayName:
        String {

        ItemLocalizationService
            .shared
            .displayName(
                uniqueName:
                    variant.uniqueName,
                languageCode:
                    selectedItemLanguage,
                fallback:
                    variant.displayName
            )
    }


    private var liquidityColor: Color {

        switch opportunity
            .liquidity
            .liquidityLevel {

        case .veryHigh:
            return AppColors.profitColor

        case .high:
            return AppColors.liquidityHigh

        case .normal:
            return AppColors.liquidityNormal

        case .low:
            return AppColors.liquidityLow

        case .veryLow:
            return AppColors.lossColor

        case .unknown:
            return AppColors.secondaryTextColor
        }
    }


    // MARK: - Private Methods

    private func priceRow(
        title: LocalizedStringKey,
        value: Double
    ) -> some View {

        HStack {

            Text(title)
                .font(
                    .system(
                        size: 15,
                        weight: .medium,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )


            Spacer()


            HStack(spacing: 6) {

                Image("silver")
                    .resizable()
                    .scaledToFit()
                    .frame(
                        width: 16,
                        height: 16
                    )


                Text(
                    verbatim:
                        formatNumber(
                            value
                        )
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
            }
        }
    }


    private func infoRow(
        title: LocalizedStringKey,
        value: Text
    ) -> some View {

        HStack {

            Text(title)

            Spacer()

            value
        }
        .font(
            .system(
                size: 12,
                design: .serif
            )
        )
        .foregroundStyle(
            AppColors.secondaryTextColor
        )
    }


    private func formatProfit(
        _ value: Double
    ) -> String {

        let sign =
            value >= 0
                ? "+"
                : ""

        return
            "\(sign)\(formatNumber(value))"
    }


    private func formatNumber(
        _ value: Double
    ) -> String {

        value.formatted(
            .number
                .grouping(.automatic)
                .precision(
                    .fractionLength(0)
                )
        )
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
                .grouping(.automatic)
        )
    }
}
