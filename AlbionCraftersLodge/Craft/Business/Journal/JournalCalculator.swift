//
//  JournalCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.10.2026.
//

import Foundation

enum JournalCalculator {

    static func calculate(
        item: Item,
        journal: Journal,
        enchantment: Int,
        craftCount: Int
    ) -> JournalCalculationResult? {

        guard craftCount > 0,
              journal.validItems.contains(item.uniqueName),
              let itemType = JournalItemTypeMapper.map(item),
              let famePerCraft = JournalFameData.famePerCraft(
                tier: item.tier,
                enchantment: enchantment,
                itemType: itemType
              ),
              let journalCapacity = JournalFameData.capacity(
                for: journal.tier
              )
        else {
            return nil
        }

        let totalFame = famePerCraft * craftCount
        let fullJournals = totalFame / journalCapacity
        let remainingFame = totalFame % journalCapacity
        let remainingProgress =
            Double(remainingFame) / Double(journalCapacity)

        return JournalCalculationResult(
            famePerCraft: famePerCraft,
            totalFame: totalFame,
            fullJournals: fullJournals,
            remainingFame: remainingFame,
            remainingProgress: remainingProgress
        )
    }
}
