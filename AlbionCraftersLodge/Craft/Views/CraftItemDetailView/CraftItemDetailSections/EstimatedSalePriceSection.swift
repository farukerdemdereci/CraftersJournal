//
//  EstimatedSalePriceSection.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.09.2026.
//

import Foundation
import SwiftUI

struct EstimatedSalePriceSection: View {

    // MARK: - Dependencies

    private let viewModel:
        CraftItemDetailViewModel


    // MARK: - Init

    init(
        viewModel:
            CraftItemDetailViewModel
    ) {
        self.viewModel =
            viewModel
    }


    // MARK: - Computed Properties

    private var estimatedSalePrice:
        EstimatedSalePrice? {

        viewModel
            .craftDetail?
            .estimatedSalePrice
    }


    // MARK: - Body

    var body: some View {

        VStack(
            alignment: .leading,
            spacing: 12
        ) {

            header

            content
        }
        .padding(
            .horizontal,
            28
        )
        .padding(
            .top,
            32
        )
        .padding(
            .bottom,
            32
        )
        .frame(
            maxWidth: .infinity,
            minHeight: 150,
            alignment: .topLeading
        )
        .background {
            cardBackground
        }
    }


    // MARK: - Header

    private var header:
        some View {

        HStack {

            Text(
                "Estimated Sale Price"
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


            Spacer()
        }
    }


    // MARK: - Content

    @ViewBuilder
    private var content:
        some View {

        switch viewModel.viewState {

        case .idle:

            EmptyView()


        case .loading:

            InlineLoadingView()


        case .loaded:

            if
                let estimatedSalePrice,
                let price =
                    estimatedSalePrice.price,
                price > 0
            {

                loadedContent(
                    estimatedSalePrice:
                        estimatedSalePrice,
                    price:
                        price
                )

            } else {

                noMarketData
            }


        case .error:

            noMarketData
        }
    }


    // MARK: - Loaded Content

    private func loadedContent(
        estimatedSalePrice:
            EstimatedSalePrice,
        price:
            Double
    ) -> some View {

        VStack(
            alignment: .leading,
            spacing: 12
        ) {

            selectedPriceRow(
                city:
                    estimatedSalePrice.city,
                price:
                    price
            )


            sectionDivider


            if
                !estimatedSalePrice
                    .prices
                    .isEmpty
            {

                Text(
                    "Average Minimum Sale Prices by City"
                )
                .font(
                    .system(
                        size: 14,
                        weight: .semibold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors
                        .secondaryTextColor
                )


                ForEach(
                    Array(
                        estimatedSalePrice
                            .prices
                            .enumerated()
                    ),
                    id: \.element.id
                ) { _, cityPrice in

                    cityPriceRow(
                        cityPrice
                    )

                    sectionDivider
                }
            }


            if let historyDays =
                estimatedSalePrice
                    .historyDays
            {

                historyRow(
                    historyDays:
                        historyDays
                )
            }
        }
    }


    // MARK: - Selected Price

    private func selectedPriceRow(
        city: String?,
        price: Double
    ) -> some View {

        HStack {

            Text(
                verbatim:
                    city ?? "-"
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


            Spacer()


            priceView(
                price:
                    price,
                iconSize:
                    18,
                fontSize:
                    18
            )
        }
    }


    // MARK: - City Price

    private func cityPriceRow(
        _ cityPrice:
            SaleCityPrice
    ) -> some View {

        HStack {

            Text(
                verbatim:
                    cityPrice.city
            )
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


            priceView(
                price:
                    Double(
                        cityPrice.price
                    ),
                iconSize:
                    15,
                fontSize:
                    15
            )
        }
    }


    // MARK: - History

    private func historyRow(
        historyDays: Int
    ) -> some View {

        HStack {

            Text(
                "Based on"
            )
            .font(
                .system(
                    size: 14,
                    weight: .medium,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors
                    .secondaryTextColor
            )


            Spacer()


            Text(
                "Last \(historyDays) Days"
            )
            .font(
                .system(
                    size: 14,
                    weight: .medium,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors
                    .secondaryTextColor
            )
        }
    }


    // MARK: - Empty State

    private var noMarketData:
        some View {

        Text(
            "No Market Data"
        )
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
    }


    // MARK: - Divider

    private var sectionDivider:
        some View {

        Rectangle()
            .fill(
                AppColors
                    .textColor
                    .opacity(
                        0.40
                    )
            )
            .frame(
                height: 1
            )
    }


    // MARK: - Background

    private var cardBackground:
        some View {

        Image(
            "parchment_card_1"
        )
        .resizable()
    }


    // MARK: - Price

    private func priceView(
        price: Double,
        iconSize: CGFloat,
        fontSize: CGFloat
    ) -> some View {

        HStack(
            spacing: 6
        ) {

            Image("silver")
                .resizable()
                .scaledToFit()
                .frame(
                    width:
                        iconSize,
                    height:
                        iconSize
                )


            Text(
                verbatim:
                    formatNumber(
                        price
                    )
            )
            .font(
                .system(
                    size: fontSize,
                    weight: .semibold,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )
        }
    }


    // MARK: - Formatting

    private func formatNumber(
        _ value: Double
    ) -> String {

        Int(
            value.rounded()
        )
        .formatted(
            .number
                .grouping(
                    .automatic
                )
        )
    }
}


#if DEBUG

#Preview {

    EstimatedSalePriceSection(
        viewModel:
            .preview
    )
    .padding()
}

#endif
