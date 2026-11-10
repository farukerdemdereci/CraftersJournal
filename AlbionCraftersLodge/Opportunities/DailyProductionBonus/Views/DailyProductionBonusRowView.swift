//
//  DailyProductionBonusRowView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

import Foundation
import SwiftUI

struct DailyProductionBonusRowView: View {

    // MARK: - Properties

    let bonuses: [DailyProductionBonus]
    let viewState: ViewState


    // MARK: - Body

    var body: some View {

        VStack(
            alignment: .leading,
            spacing: 10
        ) {

            HStack(
                spacing: 6
            ) {

                Image(
                    systemName: "sparkles"
                )
                .foregroundStyle(
                    AppColors.textColor
                )


                Text(
                    "Today's Production Bonus"
                )
                .font(
                    .system(
                        size: 16,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )
            }


            bonusContent
                .frame(
                    maxWidth: .infinity,
                    minHeight: 44,
                    maxHeight: 44,
                    alignment: .center
                )
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .padding(
            .vertical,
            4
        )
    }


    // MARK: - Views

    @ViewBuilder
    private var bonusContent: some View {

        switch viewState {

        case .idle:

            Color.clear


        case .loading:

            InlineLoadingView()


        case .loaded:

            if bonuses.isEmpty {

                unavailableView

            } else {

                HStack(
                    spacing: 4
                ) {

                    ForEach(
                        bonuses
                    ) { bonus in

                        bonusItem(
                            bonus: bonus
                        )
                    }
                }
                .frame(
                    maxWidth: .infinity,
                    minHeight: 44
                )
            }


        case .error:

            unavailableView
        }
    }


    private var unavailableView: some View {

        HStack(
            spacing: 6
        ) {

            Image(
                systemName: "info.circle"
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )


            Text(
                "No production bonus data is available right now."
            )
            .font(
                .system(
                    size: 11,
                    weight: .medium,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.secondaryTextColor
            )
            .multilineTextAlignment(
                .leading
            )
        }
        .frame(
            maxWidth: .infinity,
            minHeight: 44,
            alignment: .center
        )
        .padding(
            .horizontal,
            20
        )
        .background {

            Image(
                "daily_bonus_parchment_card"
            )
            .resizable()
        }
        .padding(
            .horizontal,
            42
        )
        .shadow(
            color:
                Color.black.opacity(
                    0.30
                ),
            radius: 4,
            x: 2,
            y: 2
        )
    }


    // MARK: - Bonus Item

    private func bonusItem(
        bonus: DailyProductionBonus
    ) -> some View {

        HStack(
            spacing: 2
        ) {

            Text(
                bonusTitleKey(
                    bonus.name
                )
            )
            .font(
                .system(
                    size: 14,
                    weight: .medium,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )
            .lineLimit(2)
            .minimumScaleFactor(
                0.8
            )


            Spacer()


            Text(
                verbatim:
                    "+\(bonus.bonusPercent)%"
            )
            .font(
                .system(
                    size: 14,
                    weight: .bold,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.profitColor
            )
            .lineLimit(1)
        }
        .padding(
            .horizontal,
            20
        )
        .frame(
            maxWidth: .infinity,
            minHeight: 44
        )
        .background {

            Image(
                "daily_bonus_parchment_card"
            )
            .resizable()
        }
        .shadow(
            color:
                Color.black.opacity(
                    0.30
                ),
            radius: 4,
            x: 2,
            y: 2
        )
    }


    // MARK: - Localization

    private func bonusTitleKey(
        _ name: String
    ) -> LocalizedStringKey {

        switch name {

        case "Sword",
             "Swords":

            return "Sword"


        case "Axe",
             "Axes":

            return "Axe"


        case "Crossbow",
             "Crossbows":

            return "Crossbow"


        case "Hammer",
             "Hammers":

            return "Hammer"


        case "Mace",
             "Maces":

            return "Mace"


        case "Knuckles",
             "War Gloves":

            return "War Gloves"


        case "Plate Helmet",
             "Plate Helmets":

            return "Plate Helmet"


        case "Plate Armor":

            return "Plate Armor"


        case "Plate Shoes":

            return "Plate Shoes"


        case "Spear",
             "Spears":

            return "Spear"


        case "Bow",
             "Bows":

            return "Bow"


        case "Nature Staff",
             "Nature Staffs":

            return "Nature Staff"


        case "Dagger",
             "Daggers":

            return "Dagger"


        case "Quarterstaff",
             "Quarterstaffs":

            return "Quarterstaff"


        case "Shapeshifter Staff",
             "Shapeshifter Staffs":

            return "Shapeshifter Staff"


        case "Leather Helmet",
             "Leather Helmets":

            return "Leather Helmet"


        case "Leather Armor":

            return "Leather Armor"


        case "Leather Shoes":

            return "Leather Shoes"


        case "Arcane Staff",
             "Arcane Staffs":

            return "Arcane Staff"


        case "Curse Staff",
             "Curse Staffs",
             "Cursed Staff":

            return "Cursed Staff"


        case "Fire Staff",
             "Fire Staffs":

            return "Fire Staff"


        case "Frost Staff",
             "Frost Staffs":

            return "Frost Staff"


        case "Holy Staff",
             "Holy Staffs":

            return "Holy Staff"


        case "Cloth Helmet",
             "Cloth Helmets":

            return "Cloth Helmet"


        case "Cloth Armor":

            return "Cloth Armor"


        case "Cloth Shoes",
             "Cloth Sandals":

            return "Cloth Shoes"


        case "Off-Hand",
             "Off-Hands":

            return "Off-Hand"


        case "Fiber":

            return "Fiber"


        case "Wood":

            return "Wood"


        case "Rock",
             "Stone":

            return "Stone"


        case "Ore":

            return "Ore"


        case "Hide":

            return "Hide"


        case "Tools":

            return "Tools"


        case "Gatherer Gear",
             "Gathering Gear":

            return "Gathering Gear"


        case "Potion",
             "Potions":

            return "Potions"


        case "Food":

            return "Food"


        case "Bag",
             "Bags":

            return "Bags"


        case "Cape",
             "Capes":

            return "Capes"


        default:

            return LocalizedStringKey(
                name
            )
        }
    }
}


#if DEBUG

#Preview {

    DailyProductionBonusRowView(
        bonuses: [
            DailyProductionBonus(
                uniqueName:
                    "COMMON_CLOTH_SHOES",
                name:
                    "Cloth Shoes",
                bonusPercent:
                    10
            ),
            DailyProductionBonus(
                uniqueName:
                    "COMMON_FIRESTAFF",
                name:
                    "Fire Staff",
                bonusPercent:
                    10
            )
        ],
        viewState:
            .loaded
    )
}

#endif
