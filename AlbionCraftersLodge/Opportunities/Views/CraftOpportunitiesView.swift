//
//  ItemListView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.08.2026.
//

import SwiftUI

struct CraftOpportunitiesView: View {

    @State private var viewModel: CraftOpportunitiesViewModel

    init(viewModel: CraftOpportunitiesViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                ZStack {
                    background

                    VStack(spacing: 0) {
                        header
                        infoSection
                        contentSection
                            .frame(
                                maxWidth: .infinity,
                                maxHeight: .infinity
                            )
                    }
                    .padding(.top, geometry.safeAreaInsets.top + 10)
                }
                .ignoresSafeArea(edges: .top)
            }
            .toolbar(.hidden, for: .navigationBar)
            .task {
                if case .idle = viewModel.state {
                    await viewModel.loadOpportunities()
                }
            }
        }
    }

    // MARK: - Background

    private var background: some View {
        Image("parchment_background_opportunities")
            .resizable()
            .ignoresSafeArea()
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            Text("Opportunities")
                .font(
                    .system(
                        size: 38,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)

            Spacer()
        }
        .padding()
    }

    // MARK: - Info

    private var infoSection: some View {
        VStack(alignment: .leading, spacing: 10) {

            Text("Based on the last 7 days of market data")
                .font(
                    .system(
                        size: 11,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.secondaryTextColor)

            if !viewModel.dailyProductionBonuses.isEmpty {
                DailyProductionBonusRowView(bonuses: viewModel.dailyProductionBonuses)
            }

            ParchmentDivider()
        }
        .padding(.horizontal, 24)
    }
    
    // MARK: - Content

    @ViewBuilder
    private var contentSection: some View {
        switch viewModel.state {

        case .idle:
            Spacer()
                
        case .loading:
            loadingState

        case .loaded:
            opportunitiesSection

        case .error(let message):
            ErrorStateView(
                title: "Something Went Wrong",
                message: message)
        }
    }
    
    // MARK: - Loading

    private var loadingState: some View {
        VStack(spacing: 10) {
            Spacer()

            ProgressView()
                .tint(AppColors.textColor)

            Text("Loading opportunities...")
                .font(
                    .system(
                        size: 16,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.secondaryTextColor)

            Spacer()
            Spacer()
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
    }

    // MARK: - Opportunities

    private var opportunitiesSection: some View {
        HStack(alignment: .top, spacing: 8) {

            CraftCategorySectionView(
                categories: viewModel.allCategories,
                selectedCategories: viewModel.selectedCategories,
                onSelect: { category in
                    viewModel.toggleCategory(category)
                },
                onClear: {
                    viewModel.clearCategories()
                }
            )
            .frame(width: 44)
            .padding(.top, 9)

            opportunityList
                .frame(maxWidth: .infinity)
        }
        .padding(.top, 16)
        .padding(.leading, 4)
        .padding(.horizontal, 16)
    }

    
    // MARK: - Opportunity List

    private var opportunityList: some View {
        ScrollView {
            LazyVStack(spacing: 4) {
                ForEach(viewModel.opportunities, id: \.variant.uniqueName) { opportunity in
                    NavigationLink {
                        CraftItemDetailView(variant: opportunity.variant)
                        
                    } label: {
                        CraftOpportunityCardView(opportunity: opportunity)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .scrollIndicators(.hidden)
    }
}

#Preview {
    CraftOpportunitiesView(
        viewModel: CraftOpportunitiesViewModel(
            previewOpportunity: .mock
        )
    )
}
