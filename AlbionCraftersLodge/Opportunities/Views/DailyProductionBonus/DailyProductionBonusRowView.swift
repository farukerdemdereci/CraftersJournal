//
//  DailyProductionBonusRowView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

import Foundation
import SwiftUI

struct DailyProductionBonusRowView: View {

    let bonuses: [String]
    let state: ViewState

    init(
        bonuses: [String],
        state: ViewState
    ) {
        self.bonuses = bonuses
        self.state = state
    }

    var body: some View {
        HStack(spacing: 8) {
            VStack(alignment: .leading, spacing: 10) {

                HStack {
                    HStack(spacing: 6) {
                        Image(systemName: "sparkles")
                            .foregroundStyle(AppColors.textColor)

                        Text("Today's Production Bonus")
                            .font(
                                .system(size: 16, weight: .bold, design: .serif)
                            )
                            .foregroundStyle(AppColors.textColor)
                    }
                }

                bonusContent
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .layoutPriority(1)
        }
        .padding(.vertical, 4)
    }

    @ViewBuilder
    private var bonusContent: some View {
        switch state {

        case .idle, .loading:
            ProgressView()
                .frame(maxWidth: .infinity, minHeight: 44)

        case .loaded:
            if bonuses.isEmpty {
                infoItem
            } else {
                HStack(spacing: 4) {
                    ForEach(bonuses, id: \.self) { uniqueName in
                        if let bonus = DailyProductionBonusMapper.bonus(
                            for: uniqueName
                        ) {
                            bonusItem(
                                uniqueName: uniqueName,
                                bonus: bonus
                            )
                        }
                    }
                }
                .frame(maxWidth: .infinity)
            }

        case .error:
            infoItem
        }
    }

    private var infoItem: some View {
        HStack {
            Image(systemName: "info.circle")
                .foregroundStyle(AppColors.secondaryTextColor)

            Text("Information is currently unavailable.")
                .font(
                    .system(size: 13, weight: .medium, design: .serif)
                )
                .foregroundStyle(AppColors.secondaryTextColor)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, minHeight: 44)
        .padding(.horizontal, 20)
        .background {
            Image("s")
                .resizable()
        }
        .padding(.horizontal, 42)
        .shadow(
            color: Color.black.opacity(0.30),
            radius: 4,
            x: 2,
            y: 2
        )
    }

    private func bonusItem(
        uniqueName: String,
        bonus: DailyProductionBonus
    ) -> some View {
        HStack(spacing: 2) {
            Text(displayName(for: uniqueName))
                .font(
                    .system(size: 14, weight: .medium, design: .serif)
                )
                .foregroundStyle(AppColors.textColor)
                .lineLimit(2)
                .minimumScaleFactor(0.8)

            Spacer()

            Text(bonusText(for: bonus))
                .font(
                    .system(size: 14, weight: .bold, design: .serif)
                )
                .foregroundStyle(AppColors.profitColor)
                .lineLimit(1)
        }
        .padding(.horizontal, 20)
        .frame(maxWidth: .infinity, minHeight: 44)
        .background {
            Image("s")
                .resizable()
        }
        .shadow(
            color: Color.black.opacity(0.30),
            radius: 4,
            x: 2,
            y: 2
        )
    }

    private func normalizedName(for uniqueName: String) -> String {
        uniqueName
            .replacingOccurrences(of: "COMMON_", with: "")
            .replacingOccurrences(of: "RARE_", with: "")
    }

    private func displayName(for uniqueName: String) -> String {
        let name = normalizedName(for: uniqueName)

        return name
            .replacingOccurrences(of: "_", with: " ")
            .capitalized
    }

    private func bonusText(for bonus: DailyProductionBonus) -> String {
        switch bonus {
        case .none:
            return ""

        case .ten:
            return "+10%"

        case .twenty:
            return "+20%"
        }
    }
}

#Preview {
    DailyProductionBonusRowView(
        bonuses: [
            "COMMON_TOOLS",
            "RARE_HOLYSTAFF"
        ],
        state: .loaded
    )
}
