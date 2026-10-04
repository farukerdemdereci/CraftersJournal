//
//  MarketFlipView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.09.2026.
//

import SwiftUI

struct MarketFlipView: View {

    let viewModel: MarketFlipViewModel
    let variants: [ItemVariant]

    private var itemIDs: [String] {
        variants.map(\.uniqueName)
    }

    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                ZStack(alignment: .top) {
                    background

                    VStack(spacing: 0) {
                        header

                        MarketFlipCityFilterView(
                            viewModel: viewModel
                        )
                        .padding(.vertical, 6)
                        
                        ParchmentDivider()
                            .padding(.horizontal, 24)

                        contentSection
                            .padding(.top, 6)
                    }
                    .padding(.top, geometry.safeAreaInsets.top + 10)

                }
                .ignoresSafeArea(edges: .top)
            }
            .toolbar(.hidden, for: .navigationBar)
            .task(id: itemIDs) {
                guard !variants.isEmpty else {
                    return
                }

                await viewModel.loadOpportunities(variants: variants)
            }
        }
    }

    // MARK: - Background

    private var background: some View {
        Image("flip")
            .resizable()
            .ignoresSafeArea()
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            Text("Flipping")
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

    // MARK: - Content

    @ViewBuilder
    private var contentSection: some View {
        switch viewModel.state {

        case .idle:
            Spacer()

        case .loading:
            LoadingStateView(
                text: "Scanning the markets..."
            )

        case .loaded:
            if viewModel.filteredOpportunities.isEmpty {
                EmptyStateView(
                    systemImage: "arrow.left.arrow.right",
                    title: "No Opportunities Found",
                    message: "No suitable flip opportunities were found in the selected cities."
                )
            } else {
                opportunityList
            }

        case .error(let message):
            ErrorStateView(
                title: "Something Went Wrong",
                message: message,
                onRetry: {
                    Task {
                        await viewModel.loadOpportunities(
                            variants: variants
                        )
                    }
                }
            )
        }
    }

    // MARK: - Opportunity List

    private var opportunityList: some View {
        ScrollView {
            LazyVStack(spacing: 4) {
                ForEach(
                    viewModel.filteredOpportunities
                ) { opportunity in
                    MarketFlipCardView(
                        opportunity: opportunity
                    )
                }
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 40)
        }
        .scrollIndicators(.hidden)
    }

    // MARK: - Sort

    private func sortButton(size: CGFloat) -> some View {
        Button {
            viewModel.toggleSort()
        } label: {
            Image(
                viewModel.sort == .profit
                ? "silver_icon"
                : "hourglass"
            )
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
            .shadow(
                color: .black.opacity(0.2),
                radius: 2,
                y: 1
            )
        }
        .buttonStyle(.plain)
    }
}
