//
//  DecimalExtension.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//
import Foundation

extension Decimal {
    
    func rounded(
        scale: Int = 2,
        roundingMode: NSDecimalNumber.RoundingMode = .plain
    ) -> Decimal {
        var value = self
        var result = Decimal()

        NSDecimalRound(&result, &value, scale, roundingMode)
        return result
    }
}
