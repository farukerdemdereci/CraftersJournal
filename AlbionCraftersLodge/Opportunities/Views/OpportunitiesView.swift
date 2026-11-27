//
//  OpportunitiesView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.08.2026.
//

import Foundation
import SwiftUI


struct OpportunitiesView: View {

    // MARK: - Dependencies
    private let itemListService: ItemListServiceProtocol
    
    private var viewModel:
        OpportunitiesViewModel

    private let selectedServer:
        AlbionServer

    private let onServerChange:
        (AlbionServer) -> Void


    // MARK: - State

    @State
    private var isInfoPresented =
        false


    // MARK: - Environment

    @Environment(\.locale)
    private var locale


    // MARK: - Init

    init(
        itemListService: ItemListServiceProtocol,
        
        viewModel:
            OpportunitiesViewModel,

        selectedServer:
            AlbionServer,

        onServerChange:
            @escaping (
                AlbionServer
            ) -> Void
    ) {
        self.itemListService = itemListService
        
        self.viewModel =
            viewModel

        self.selectedServer =
            selectedServer

        self.onServerChange =
            onServerChange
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

                        infoSection


                        opportunitiesSection
                            .frame(
                                maxWidth:
                                    .infinity,

                                maxHeight:
                                    .infinity
                            )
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
            .sheet(
                isPresented:
                    $isInfoPresented
            ) {

                OpportunitiesInfoView()
                    .presentationDetents(
                        [
                            .large
                        ]
                    )
                    .presentationDragIndicator(
                        .visible
                    )
            }
            .task {

                if case .idle =
                    viewModel.viewState
                {

                    await viewModel
                        .loadOpportunities()
                }
            }
            .onAppear {

                Task {

                    await viewModel
                        .loadDailyProductionBonuses()
                }
            }
        }
    }


    // MARK: - Background

    private var background:
        some View {

        Image(
            "opportunities"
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
                "Opportunities"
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


            Button {

                isInfoPresented =
                    true

            } label: {

                Image(
                    systemName:
                        "info.circle.fill"
                )
                .font(
                    .system(
                        size: 28,
                        weight: .semibold
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )
                .frame(
                    width: 44,
                    height: 44
                )
                .background {

                    Circle()
                        .fill(
                            Color.white
                                .opacity(
                                    0.32
                                )
                        )
                        .frame(
                            width: 36,
                            height: 36
                        )
                }
                .contentShape(
                    Circle()
                )
            }
            .buttonStyle(
                .plain
            )
            .accessibilityLabel(
                "About Opportunities"
            )
        }
        .padding()
    }


    // MARK: - Info

    private var infoSection:
        some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            DailyProductionBonusRowView(
                bonuses:
                    viewModel
                        .dailyProductionBonuses,

                viewState:
                    viewModel
                        .dailyProductionBonusState
            )


            ParchmentDivider()
        }
        .padding(
            .horizontal,
            16
        )
    }


    // MARK: - Opportunities

    private var opportunitiesSection:
        some View {

        HStack(
            alignment: .top,
            spacing: 8
        ) {

            OpportunityCategorySectionView(
                categories:
                    viewModel
                        .allCategories,

                selectedCategories:
                    viewModel
                        .selectedCategories,

                onSelect: {
                    category in

                    viewModel
                        .toggleCategory(
                            category
                        )
                },

                onClear: {

                    viewModel
                        .clearCategories()
                }
            )
            .frame(
                width: 44
            )
            .padding(
                .top,
                6
            )


            opportunityContent
                .frame(
                    maxWidth:
                        .infinity,

                    maxHeight:
                        .infinity,

                    alignment:
                        .topLeading
                )
        }
        .frame(
            maxWidth:
                .infinity,

            maxHeight:
                .infinity,

            alignment:
                .topLeading
        )
        .padding(
            .horizontal,
            16
        )
        .padding(
            .leading,
            4
        )
        .padding(
            .top,
            6
        )
        .clipped()
    }


    // MARK: - Opportunity Content

    @ViewBuilder
    private var opportunityContent:
        some View {

        switch viewModel.viewState {

        case .idle:

            Color.clear


        case .loading:

            LoadingStateView(
                text:
                    localized(
                        "Loading opportunities..."
                    )
            )


        case .loaded:

            if
                viewModel
                    .opportunities
                    .isEmpty
            {

                EmptyStateView(
                    systemImage:
                        "sparkles",

                    title:
                        localized(
                            "No Opportunities Found"
                        ),

                    message:
                        emptyStateMessage
                )

            } else {

                opportunityList
            }


        case .error(
            let message
        ):

            ErrorStateView(
                title:
                    localized(
                        "Something Went Wrong"
                    ),

                message:
                    message,

                onRetry: {

                    Task {

                        await viewModel
                            .loadOpportunities()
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
                        .opportunities
                ) { opportunity in

                    if let variant =
                        viewModel.variant(
                            for:
                                opportunity
                        )
                    {

                        NavigationLink {

                            CraftItemDetailView(
                                viewModel:
                                    CraftItemDetailViewModel(
                                        server:
                                            selectedServer,

                                        variant:
                                            variant, itemListService: itemListService
                                    )
                            )

                        } label: {

                            OpportunityCardView(
                                opportunity:
                                    opportunity,

                                variant:
                                    variant
                            )
                        }
                        .buttonStyle(
                            .plain
                        )
                    }
                }
            }
        }
        .scrollIndicators(
            .hidden
        )
    }


    // MARK: - Empty State

    private var emptyStateMessage:
        String {

        if
            viewModel
                .selectedCategories
                .isEmpty
        {

            return localized(
                "No profitable crafting opportunities were found."
            )
        }


        return localized(
            "No profitable opportunities were found for the selected categories."
        )
    }


    // MARK: - Localization

    private func localized(
        _ resource:
            LocalizedStringResource
    ) -> String {

        var resource =
            resource

        resource.locale =
            locale

        return String(
            localized:
                resource
        )
    }
}
