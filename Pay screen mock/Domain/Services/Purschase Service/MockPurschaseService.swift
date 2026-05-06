//
//  PurschaseService.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

import Foundation

actor MockPurchaseService: PurchaseServiceProtocol {
   
    private let mockPlans: [SubscriptionPlan] = [
        SubscriptionPlan(
            id: UUID(),
            type: .yearly,
            billingPeriod: .month,
            price: .init(amount: 129.99, currencyCode: "$"),
            trialPeriod: nil,
            isBestValue: true
        ),
        SubscriptionPlan(
            id: UUID(),
            type: .monthly,
            billingPeriod: .month,
            price: .init(amount: 14.99, currencyCode: "$"),
            trialPeriod: .init(value: 7, unit: .day),
            isBestValue: false
        )
        
    ]

    func purchase(plan: SubscriptionPlan) async throws {
        try await Task.sleep(for: .seconds(1.5))
        if Bool.random() {
            return
        } else {
            throw PurchaseError.failed
        }
    }

    func restorePurchases() async throws {
        try await Task.sleep(for: .seconds(1))
    }
    
    func fetchPlans() async throws -> [SubscriptionPlan] {
        try await Task.sleep(for: .seconds(1))
        return mockPlans
    }

}
