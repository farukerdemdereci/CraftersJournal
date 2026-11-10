//
//  MarketFlipView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.09.2026.
//

import SwiftUI

struct MarketFlipView: View {

    // MARK: - Dependencies

    private let viewModel:
        MarketFlipViewModel


    // MARK: - Init

    init(
        viewModel:
            MarketFlipViewModel
    ) {

        self.viewModel =
            viewModel
    }


    // MARK: - Body

    var body: some View {

        NavigationStack {

            GeometryReader { geometry in

                ZStack(
                    alignment: .top
                ) {

                    background


                    VStack(
                        spacing: 0
                    ) {

                        header


                        MarketFlipCityFilterView(
                            viewModel:
                                viewModel
                        )
                        .padding(
                            .vertical,
                            6
                        )


                        ParchmentDivider()
                            .padding(
                                .horizontal,
                                24
                            )


                        contentSection
                            .frame(
                                maxWidth:
                                    .infinity,

                                maxHeight:
                                    .infinity,

                                alignment:
                                    .topLeading
                            )
                            .padding(
                                .top,
                                6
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
            .task {

                if case .idle =
                    viewModel.viewState
                {

                    await viewModel
                        .loadMarketFlips()
                }
            }
        }
    }


    // MARK: - Background

    private var background:
        some View {

        Image(
            "flip"
        )
        .resizable()
        .ignoresSafeArea()
    }


    // MARK: - Header

    private var header:
        some View {

        HStack(
            spacing: 12
        ) {

            Text(
                "Flipping"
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


            sortControl
        }
        .padding()
    }


    // MARK: - Sort Control

    private var sortControl:
        some View {

        HStack(
            spacing: 0
        ) {

            Button {

                if viewModel.sort != .profit {

                    viewModel.toggleSort()
                }

            } label: {

                Text(
                    "Profit"
                )
                .font(
                    .system(
                        size: 13,
                        weight: .semibold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )
                .frame(
                    width: 54,
                    height: 34
                )
                .background {

                    if viewModel.sort == .profit {

                        Capsule()
                            .fill(
                                Color.white
                                    .opacity(
                                        0.38
                                    )
                            )
                    }
                }
            }
            .buttonStyle(
                .plain
            )


            Button {

                if viewModel.sort == .profit {

                    viewModel.toggleSort()
                }

            } label: {

                Text(
                    "Recent"
                )
                .font(
                    .system(
                        size: 13,
                        weight: .semibold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )
                .frame(
                    width: 58,
                    height: 34
                )
                .background {

                    if viewModel.sort != .profit {

                        Capsule()
                            .fill(
                                Color.white
                                    .opacity(
                                        0.38
                                    )
                            )
                    }
                }
            }
            .buttonStyle(
                .plain
            )
        }
        .padding(
            3
        )
        .background {

            Capsule()
                .fill(
                    Color.white
                        .opacity(
                            0.18
                        )
                )
        }
        .overlay {

            Capsule()
                .stroke(
                    AppColors.textColor
                        .opacity(
                            0.18
                        ),
                    lineWidth: 1
                )
        }
    }


    // MARK: - Content

    @ViewBuilder
    private var contentSection:
        some View {

        switch viewModel.viewState {

        case .idle:

            Spacer()


        case .loading:

            LoadingStateView(
                text:
                    "Scanning the markets..."
            )


        case .loaded:

            if
                viewModel
                    .filteredOpportunities
                    .isEmpty
            {

                EmptyStateView(
                    systemImage:
                        "arrow.left.arrow.right",

                    title:
                        "No Opportunities Found",

                    message:
                        "No suitable flip opportunities were found in the selected cities."
                )

            } else {

                opportunityList
            }


        case .error(
            let message
        ):

            ErrorStateView(
                title:
                    "Something Went Wrong",

                message:
                    message,

                onRetry: {

                    Task {

                        await viewModel
                            .loadMarketFlips()
                    }
                }
            )
        }
    }


    // MARK: - Opportunity List

    private var opportunityList:
        some View {

        ScrollView {

            LazyVStack(
                spacing: 4
            ) {

                ForEach(
                    viewModel
                        .filteredOpportunities
                ) { opportunity in

                    MarketFlipCardView(
                        opportunity:
                            opportunity
                    )
                    .task {

                        if
                            opportunity.id
                            ==
                            viewModel
                                .filteredOpportunities
                                .last?
                                .id
                        {

                            await viewModel
                                .loadMore()
                        }
                    }
                }


                if viewModel.hasMore {

                    ProgressView()
                        .padding(
                            .vertical,
                            16
                        )
                }
            }
            .padding(
                .horizontal,
                12
            )
            .padding(
                .top,
                2
            )
            .padding(
                .bottom,
                40
            )
        }
        .scrollIndicators(
            .hidden
        )
    }
}


#if DEBUG

#Preview {

    MarketFlipView(
        viewModel:
            .preview
    )
}

#endif
