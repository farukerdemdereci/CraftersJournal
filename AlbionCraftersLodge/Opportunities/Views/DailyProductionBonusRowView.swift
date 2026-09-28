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

    init(
        bonuses: [String],
    ) {
        self.bonuses = bonuses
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
                                .system(
                                    size: 16,
                                    weight: .bold,
                                    design: .serif
                                )
                            )
                            .foregroundStyle(AppColors.textColor)
                    }
                }

                HStack(spacing: 10) {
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
            .frame(
                maxWidth: .infinity,
                alignment: .leading
            )
            .layoutPriority(1)

            Button {

            } label: {
                ZStack {
                    Image("wax")
                        .resizable()
                        .scaledToFit()
                        .frame(
                            width: 60,
                            height: 60
                        )

                    Image("silver_icon")
                        .resizable()
                        .scaledToFit()
                        .frame(
                            width: 25,
                            height: 25
                        )
                }
            }
            .buttonStyle(PressableButtonStyle())
        }
        .frame(maxWidth: .infinity)
    }

    private func bonusItem(
        uniqueName: String,
        bonus: DailyProductionBonus
    ) -> some View {
        HStack(spacing: 2) {

            Text(displayName(for: uniqueName))
                .font(
                    .system(
                        size: 14,
                        weight: .medium,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)
                .lineLimit(2)
                .minimumScaleFactor(0.8)

            Spacer()

            Text(bonusText(for: bonus))
                .font(
                    .system(
                        size: 14,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.profitColor)
                .lineLimit(1)
        }
        .padding(.horizontal, 10)
        .frame(
            maxWidth: .infinity,
            minHeight: 40
        )
        .background(
            Color.secondary.opacity(0.08)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(
                    AppColors.textColor.opacity(0.18),
                    lineWidth: 1
                )
        )
        .clipShape(
            RoundedRectangle(cornerRadius: 8)
        )
    }

    private func normalizedName(
        for uniqueName: String
    ) -> String {
        uniqueName
            .replacingOccurrences(of: "COMMON_", with: "")
            .replacingOccurrences(of: "RARE_", with: "")
    }

    private func displayName(
        for uniqueName: String
    ) -> String {
        let name = normalizedName(
            for: uniqueName
        )

        switch name {
        case "HOLYSTAFF":
            return "Holy Staff"

        case "TOOLS":
            return "Tools"

        default:
            return name
                .replacingOccurrences(of: "_", with: " ")
                .capitalized
        }
    }

    private func bonusText(
        for bonus: DailyProductionBonus
    ) -> String {
        switch bonus {
        case .none:
            return ""

        case .ten:
            return "+10%"

        case .twenty:
            return "+20%"
        }
    }

    private func remainingTimeText(
        until expiresAt: Date,
        from currentDate: Date
    ) -> String {
        let remainingSeconds = max(
            0,
            Int(
                expiresAt.timeIntervalSince(
                    currentDate
                )
            )
        )

        let hours = remainingSeconds / 3600
        let minutes = (remainingSeconds % 3600) / 60

        return "Ends in \(hours)h \(minutes)m"
    }
}

#Preview {
    DailyProductionBonusRowView(
        bonuses: [
            "COMMON_TOOLS",
            "RARE_HOLYSTAFF"
        ],
    )
    .padding(10)
}
