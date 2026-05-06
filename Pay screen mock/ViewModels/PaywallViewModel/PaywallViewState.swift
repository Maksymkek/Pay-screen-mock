//
//  PaywallViewState.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

struct PaywallViewState {
    
    var plans: [SubscriptionPlan]
    var selectedPlan: SubscriptionPlan?
    var purchaseState: PurchaseState
}

enum PurchaseState: Equatable {
    
    case idle
    case loading
    case success
    case failed(String)
}
