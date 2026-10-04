//
//  ItemListView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.08.2026.
//

import SwiftUI

struct OpportunitiesView: View {

    @State private var viewModel: OpportunitiesViewModel

    init(viewModel: OpportunitiesViewModel) {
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
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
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
        Image("opportunities")
            .resizable()
            .ignoresSafeArea()
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            Text("Opportunities")
                .font(
                    .system(size: 38, weight: .bold, design: .serif)
                )
                .foregroundStyle(AppColors.textColor)

            Spacer()
        }
        .padding()
    }

    // MARK: - Info

    private var infoSection: some View {
        VStack(alignment: .leading, spacing: 10) {

            DailyProductionBonusRowView(
                bonuses: viewModel.dailyProductionBonuses,
                state: viewModel.dailyProductionBonusState
            )

            ParchmentDivider()
        }
        .padding(.horizontal, 16)
    }
    
    // MARK: - Content
    
    @ViewBuilder
    private var contentSection: some View {
        switch viewModel.state {

        case .idle:
            Spacer()

        case .loading:
            opportunitiesSection

        case .loaded:
            if viewModel.opportunities.isEmpty {
                EmptyStateView(
                    systemImage: "sparkles",
                    title: "No Opportunities Found",
                    message: "No profitable crafting opportunities were found."
                )
            } else {
                opportunitiesSection
            }

        case .error(let message):
            ErrorStateView(
                title: "Something Went Wrong",
                message: message,
                onRetry: {
                    Task {
                        await viewModel.loadOpportunities()
                    }
                }
            )
        }
    }

    // MARK: - Opportunities

    private var opportunitiesSection: some View {
        HStack(alignment: .top, spacing: 8) {

            OpportunityCategorySectionView(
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
            .padding(.top, 6)

            opportunityList
                .frame(maxWidth: .infinity)
        }
        .padding(.leading, 4)
        .padding(.horizontal, 16)
        .clipped()
        .padding(.top, 6)
    }

    
    // MARK: - Opportunity List

    @ViewBuilder
    private var opportunityList: some View {
        switch viewModel.state {

        case .loading:
            LoadingStateView(
                text: "Loading opportunities..."
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)

        default:
            ScrollView {
                LazyVStack(spacing: 4) {
                    ForEach(viewModel.opportunities) { opportunity in
                        NavigationLink {
                            CraftItemDetailView(
                                variant: opportunity.variant
                            )

                        } label: {
                            OpportunityCraftCardView(
                                opportunity: opportunity
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
    }
}

#Preview {
    OpportunitiesView(
        viewModel: OpportunitiesViewModel(previewOpportunity: .mock)
    )
}
