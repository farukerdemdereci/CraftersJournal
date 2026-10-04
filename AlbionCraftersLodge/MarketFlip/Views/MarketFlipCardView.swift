//
//  MarketFlipCardView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.09.2026.
//

import Foundation
import SwiftUI

struct MarketFlipCardView: View {

    let opportunity: MarketFlipOpportunity

    var body: some View {
        VStack(alignment: .center, spacing: 8) {
            cardHeader
            
            ParchmentDivider()
                .padding(.horizontal, 10)
                .padding(.bottom, 6)
            
            marketRoute
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 16)
        .padding(.top, 28)
        .padding(.bottom, 28)
        .background {
            cardBackground
        }
        .shadow(
            color: .black.opacity(0.20),
            radius: 4,
            y: 3
        )
    }

    // MARK: - Background

    private var cardBackground: some View {
        Image("parchment_card")
            .resizable()
    }

    // MARK: - Header

    private var cardHeader: some View {
        HStack(spacing: 6) {
            
            AlbionItemImageView(
                uniqueName: opportunity.itemID,
                size: 70
            )
            .padding(.leading)

            VStack(alignment: .leading, spacing: 4) {
                Text(opportunity.displayName)
                    .font(
                        .system(
                            size: 14,
                            weight: .bold,
                            design: .serif
                        )
                    )
                    .lineLimit(1)
                    .minimumScaleFactor(0.70)

                Text(opportunity.quality.name)
                    .font(.caption)
                    .foregroundStyle(
                        AppColors.secondaryTextColor
                    )
            }
            .padding(.trailing)
            
            VStack(alignment: .trailing, spacing: 4) {
                Text(
                    formatProfit(
                        opportunity.grossProfit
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

                Text(
                    String(
                        format: "%.1f%%",
                        opportunity.profitMargin
                    )
                )
                .font(.caption)
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )
            }
            .padding(.trailing)
        }
    }

    // MARK: - Market Route

    private var marketRoute: some View {
        HStack(alignment: .center, spacing: 4) {
            marketSide(
                title: "BUY FROM SELL ORDER",
                city: opportunity.sourceCity,
                price: opportunity.sourcePrice,
                date: opportunity.sourceDate,
                alignment: .leading
            )
            .padding(.leading)

            Image(systemName: "arrow.right")
                .font(
                    .system(
                        size: 19,
                        weight: .medium
                    )
                )
                .foregroundStyle(
                    AppColors.secondaryTextColor.opacity(0.72)
                )
                .frame(width: 18)

            marketSide(
                title: "SELL TO BUY ORDER",
                city: opportunity.targetCity,
                price: opportunity.targetPrice,
                date: opportunity.targetDate,
                alignment: .trailing
            )
            .padding(.trailing)
        }
    }

    private func marketSide(
        title: String,
        city: String,
        price: Int,
        date: String,
        alignment: HorizontalAlignment
    ) -> some View {

        VStack(alignment: alignment, spacing: 8) {
            Text(title)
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
                .frame(
                    maxWidth: .infinity,
                    alignment: alignment == .leading
                    ? .leading
                    : .center
                )

            HStack(spacing: 6) {
                if alignment == .trailing {
                    Spacer(minLength: 0)
                }

                Image(
                    CityImageResolver.imageName(
                        for: city
                    )
                )
                .resizable()
                .scaledToFit()
                .frame(
                    width: 44,
                    height: 44
                )

                VStack(alignment: .leading, spacing: 4) {
                    Text(city)
                        .font(
                            .system(
                                size: 12,
                                weight: .bold,
                                design: .serif
                            )
                        )
                        .lineLimit(1)

                    HStack(spacing: 6) {
                        Image("silver")
                            .resizable()
                            .scaledToFit()
                            .frame(
                                width: 14,
                                height: 14
                            )

                        Text(
                            formatNumber(price)
                        )
                        .font(
                            .system(
                                size: 12,
                                weight: .semibold,
                                design: .serif
                            )
                        )
                    }

                    Label(
                        MarketDateFormatter.timeAgo(
                            from: date
                        ),
                        systemImage: "clock"
                    )
                    .font(.caption2)
                    .foregroundStyle(
                        AppColors.secondaryTextColor
                    )
                }

                if alignment == .leading {
                    Spacer(minLength: 1)
                }
            }
        }
        .frame(
            maxWidth: .infinity,
            alignment: alignment == .leading
            ? .leading
            : .trailing
        )
    }

    // MARK: - Presentation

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
    MarketFlipCardView(
        opportunity: .mock
    )
}
