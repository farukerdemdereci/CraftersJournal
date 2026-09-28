//
//  CraftOpportunityCardView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

import Foundation
import SwiftUI

struct CraftOpportunityCardView: View {

    let opportunity: CraftOpportunity

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            cardHeader

            ParchmentDivider()

            priceSection

            ParchmentDivider()

            footerSection
        }
        .padding(.horizontal, 24)
        .padding(.top, 24)
        .padding(.bottom, 24)
        .background {
            cardBackground
        }
        .shadow(
            color: .black.opacity(0.20),
            radius: 3,
            y: 3
        )
    }

    // MARK: - Header

    private var cardHeader: some View {
        HStack(spacing: 8) {
            AlbionItemImageView(
                uniqueName: opportunity.variant.uniqueName,
                size: 72
            )

            VStack(alignment: .leading, spacing: 6) {
                Text(opportunity.variant.displayName)
                    .font(
                        .system(
                            size: 18,
                            weight: .bold,
                            design: .serif
                        )
                    )
                    .foregroundStyle(AppColors.textColor)
                    .lineLimit(1)

                HStack(spacing: 8) {
                    Text("Tier \(opportunity.variant.tier)")

                    if opportunity.variant.enchantment > 0 {
                        Text("•")

                        Text(
                            "Enchantment \(opportunity.variant.enchantment)"
                        )
                    }
                }
                .font(
                    .system(
                        size: 13,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.secondaryTextColor)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(
                    .system(
                        size: 16,
                        weight: .semibold
                    )
                )
                .foregroundStyle(
                    AppColors.textColor.opacity(0.80)
                )
        }
    }

    // MARK: - Prices

    private var priceSection: some View {
        VStack(spacing: 8) {
            priceRow(
                title: "Craft Cost",
                value: opportunity.craftCost
            )

            priceRow(
                title: "Minimum Sale Price",
                value: opportunity.goodAverageSalePrice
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
                    .foregroundStyle(AppColors.textColor)

                Spacer()

                VStack(alignment: .trailing, spacing: 6) {
                    Text(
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
                    .foregroundStyle(AppColors.profitColor)

                    Text(
                        String(
                            format: "%.1f%%",
                            opportunity.profitMargin
                        )
                    )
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
            }
        }
    }

    private func priceRow(title: String, value: Int) -> some View {
        HStack {
            Text(title)
                .font(
                    .system(
                        size: 15,
                        weight: .medium,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)

            Spacer()

            HStack(spacing: 6) {
                Image("silver")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16, height: 16)

                Text(
                    formatNumber(value)
                )
                .font(
                    .system(
                        size: 16,
                        weight: .semibold,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)
            }
        }
    }

    // MARK: - Footer

    private var footerSection: some View {
        HStack {
            Text("Weekly Sales")
                .font(
                    .system(
                        size: 14,
                        weight: .medium,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )

            Spacer()

            Text(
                formatNumber(
                    opportunity.weeklySalesCount
                )
            )
            .font(
                .system(
                    size: 16,
                    weight: .bold,
                    design: .serif
                )
            )
            .foregroundStyle(AppColors.textColor)
        }
        .padding(.horizontal, 6)
    }

    // MARK: - Background

    private var cardBackground: some View {
        Image("parchment_card_1")
            .resizable()
    }

    // MARK: - Formatting

    private func formatProfit(_ value: Int) -> String {
        let sign = value >= 0 ? "+" : ""

        return "\(sign)\(formatNumber(value))"
    }

    private func formatNumber(_ value: Int) -> String {
        value.formatted(
            .number.grouping(.automatic)
        )
    }
}

#Preview {
    CraftOpportunityCardView(
        opportunity: .mock
    )
    .padding()
}
