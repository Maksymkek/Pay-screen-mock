//
//  PurschaseServiceProtocol.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

protocol PurschaseServiceProtocol {

    func purchase(plan: SubscriptionPlan) async throws
    
    func restorePurchases() async throws
    
    func fetchPlans() async throws -> [SubscriptionPlan]
}
