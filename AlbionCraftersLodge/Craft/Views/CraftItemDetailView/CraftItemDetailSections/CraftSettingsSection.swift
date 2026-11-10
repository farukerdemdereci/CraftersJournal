//
//  CraftSettingsSection.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 25.09.2026.
//

import SwiftUI

struct CraftSettingsSection: View {

    // MARK: - Dependencies

    @Bindable
    var viewModel:
        CraftItemDetailViewModel


    // MARK: - State

    @FocusState
    private var isInputFocused:
        Bool


    // MARK: - Body

    var body: some View {

        VStack(
            alignment: .leading,
            spacing: 12
        ) {

            Text(
                "Craft Settings"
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


            quantityRow

            settingsDivider

            focusRow

            settingsDivider

            dailyProductionBonus

            settingsDivider

            craftCityRow

            settingsDivider

            resourceReturnRow
        }
        .frame(
            maxWidth: .infinity,
            minHeight: 150,
            alignment: .topLeading
        )
        .padding(
            .horizontal,
            28
        )
        .padding(
            .vertical,
            32
        )
        .background {
            cardBackground
        }
        .shadow(
            color:
                .black.opacity(
                    0.20
                ),
            radius: 3,
            y: 3
        )
    }


    // MARK: - Views

    private var quantityRow:
        some View {

        HStack {

            Text("Quantity")
                .font(
                    .system(
                        size: 18,
                        weight: .medium,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )


            Spacer()


            HStack(
                spacing: 12
            ) {

                quantityButton(
                    systemName: "minus"
                ) {

                    isInputFocused =
                        false


                    guard
                        viewModel.quantity > 1
                    else {
                        return
                    }


                    viewModel.quantity -= 1
                }


                TextField(
                    "0",
                    value:
                        $viewModel.quantity,
                    format:
                        .number
                )
                .keyboardType(
                    .numberPad
                )
                .multilineTextAlignment(
                    .center
                )
                .font(
                    .system(
                        size: 18,
                        weight: .medium,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )
                .frame(
                    width: 40
                )
                .focused(
                    $isInputFocused
                )
                .onChange(
                    of: viewModel.quantity
                ) {

                    Task {

                        await viewModel
                            .calculate()
                    }
                }


                quantityButton(
                    systemName: "plus"
                ) {

                    isInputFocused =
                        false

                    viewModel.quantity += 1
                }
            }
        }
        .padding(
            .vertical,
            8
        )
    }


    private var focusRow:
        some View {

        HStack {

            Text(
                "Use Focus"
            )
            .font(
                .system(
                    size: 18,
                    weight: .medium,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )


            Spacer()


            Button {

                isInputFocused =
                    false


                withAnimation(
                    .easeInOut(
                        duration: 0.18
                    )
                ) {

                    viewModel
                        .useFocus
                        .toggle()
                }


                Task {

                    await viewModel
                        .calculate()
                }

            } label: {

                ZStack {

                    Capsule()
                        .fill(
                            AppColors
                                .selectedBrown
                                .opacity(
                                    0.15
                                )
                        )
                        .frame(
                            width: 60,
                            height: 32
                        )


                    Circle()
                        .fill(
                            viewModel.useFocus
                                ? Color.green
                                    .opacity(
                                        0.50
                                    )
                                : AppColors
                                    .parchmentColor
                                    .opacity(
                                        0.90
                                    )
                        )
                        .frame(
                            width: 28,
                            height: 28
                        )
                        .overlay {

                            Circle()
                                .stroke(
                                    AppColors
                                        .textColor
                                        .opacity(
                                            0.18
                                        ),
                                    lineWidth: 1
                                )
                        }
                        .offset(
                            x:
                                viewModel.useFocus
                                    ? 13
                                    : -13
                        )
                }
            }
            .buttonStyle(
                .plain
            )
        }
        .padding(
            .vertical,
            8
        )
        .contentShape(
            Rectangle()
        )
        .onTapGesture {

            isInputFocused =
                false
        }
    }


    private var dailyProductionBonus:
        some View {

        VStack(
            alignment: .leading,
            spacing: 12
        ) {

            Text(
                "Daily Production Bonus"
            )
            .font(
                .system(
                    size: 18,
                    weight: .medium,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )


            HStack(
                spacing: 0
            ) {

                ForEach(
                    Array(
                        CraftDailyProductionBonus
                            .allCases
                            .enumerated()
                    ),
                    id: \.offset
                ) { index, bonus in


                    let isSelected =
                        viewModel
                            .dailyProductionBonus
                        == bonus


                    Button {

                        isInputFocused =
                            false

                        viewModel
                            .dailyProductionBonus =
                            bonus


                        Task {

                            await viewModel
                                .calculate()
                        }

                    } label: {

                        // bonus.title normal String olduğu için
                        // localization key'e çeviriyoruz.
                        Text(
                            LocalizedStringKey(
                                bonus.title
                            )
                        )
                        .font(
                            .system(
                                size: 16,
                                weight:
                                    isSelected
                                        ? .bold
                                        : .semibold,
                                design:
                                    .serif
                            )
                        )
                        .foregroundStyle(
                            AppColors.textColor
                        )
                        .frame(
                            maxWidth:
                                .infinity
                        )
                        .frame(
                            height: 40
                        )
                        .background {

                            if isSelected {

                                RoundedRectangle(
                                    cornerRadius: 7
                                )
                                .fill(
                                    AppColors
                                        .parchmentColor
                                        .opacity(
                                            0.90
                                        )
                                )
                                .overlay {

                                    RoundedRectangle(
                                        cornerRadius: 7
                                    )
                                    .stroke(
                                        AppColors
                                            .textColor
                                            .opacity(
                                                0.30
                                            ),
                                        lineWidth: 1
                                    )
                                }
                            }
                        }
                    }
                    .buttonStyle(
                        .plain
                    )


                    if
                        index
                        < CraftDailyProductionBonus
                            .allCases
                            .count
                            - 1
                    {

                        Rectangle()
                            .fill(
                                AppColors
                                    .textColor
                                    .opacity(
                                        0.15
                                    )
                            )
                            .frame(
                                width: 1,
                                height: 30
                            )
                    }
                }
            }
            .frame(
                height: 40
            )
            .padding(3)
            .background {

                RoundedRectangle(
                    cornerRadius: 9
                )
                .fill(
                    AppColors
                        .selectedBrown
                        .opacity(
                            0.10
                        )
                )
            }
            .overlay {

                RoundedRectangle(
                    cornerRadius: 9
                )
                .stroke(
                    AppColors
                        .textColor
                        .opacity(
                            0.10
                        ),
                    lineWidth: 1
                )
            }
        }
        .padding(
            .vertical,
            8
        )
        .contentShape(
            Rectangle()
        )
        .onTapGesture {

            isInputFocused =
                false
        }
    }


    private var craftCityRow:
        some View {

        HStack {

            Text(
                "Craft City"
            )
            .font(
                .system(
                    size: 18,
                    weight: .medium,
                    design: .serif
                )
            )


            Spacer()


            Text(
                verbatim:
                    viewModel
                        .variant
                        .craftCity?
                        .rawValue
                    ?? "-"
            )
            .font(
                .system(
                    size: 18,
                    weight: .semibold,
                    design: .serif
                )
            )
        }
        .foregroundStyle(
            AppColors.textColor
        )
        .padding(
            .vertical,
            8
        )
        .contentShape(
            Rectangle()
        )
        .onTapGesture {

            isInputFocused =
                false
        }
    }


    private var resourceReturnRow:
        some View {

        HStack {

            Text(
                "Resource Return"
            )
            .font(
                .system(
                    size: 18,
                    weight: .medium,
                    design: .serif
                )
            )


            Spacer()


            Text(
                verbatim:
                    viewModel
                        .resourceReturnRate
                        .formatted(
                            .percent
                                .precision(
                                    .fractionLength(
                                        1
                                    )
                                )
                        )
            )
            .font(
                .system(
                    size: 18,
                    weight: .semibold,
                    design: .serif
                )
            )
        }
        .foregroundStyle(
            AppColors.textColor
        )
        .padding(
            .vertical,
            8
        )
        .contentShape(
            Rectangle()
        )
        .onTapGesture {

            isInputFocused =
                false
        }
    }


    private var settingsDivider:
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


    private var cardBackground:
        some View {

        Image(
            "parchment_card_3"
        )
        .resizable()
        .contentShape(
            Rectangle()
        )
        .onTapGesture {

            isInputFocused =
                false
        }
    }


    // MARK: - Private Methods

    private func quantityButton(
        systemName: String,
        action:
            @escaping () -> Void
    ) -> some View {

        Button(
            action:
                action
        ) {

            Image(
                systemName:
                    systemName
            )
            .font(
                .system(
                    size: 16,
                    weight: .semibold
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )
            .frame(
                width: 40,
                height: 40
            )
            .background {

                RoundedRectangle(
                    cornerRadius: 6
                )
                .fill(
                    AppColors
                        .parchmentColor
                        .opacity(
                            0.90
                        )
                )
            }
            .overlay {

                RoundedRectangle(
                    cornerRadius: 6
                )
                .stroke(
                    AppColors
                        .textColor
                        .opacity(
                            0.30
                        ),
                    lineWidth: 1
                )
            }
        }
        .buttonStyle(
            .plain
        )
    }
}


#if DEBUG

#Preview {

    CraftSettingsSection(
        viewModel:
            .preview
    )
    .padding()
}

#endif
