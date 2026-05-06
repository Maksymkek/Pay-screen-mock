//
//  PaywallViewState.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

struct PaywallViewState {
    
    var selectedPlan: SubscriptionPlan?
    var purchaseState: PurchaseState

    init(
        selectedPlan: SubscriptionPlan? = nil,
        purchaseState: PurchaseState = .idle
    ) {
        self.selectedPlan = selectedPlan
        self.purchaseState = purchaseState
    }

    func copyWith(
        selectedPlan: SubscriptionPlan?? = nil,
        purchaseState: PurchaseState? = nil
    ) -> PaywallViewState {
        PaywallViewState(
            selectedPlan: selectedPlan ?? self.selectedPlan,
            purchaseState: purchaseState ?? self.purchaseState
        )
    }
}

enum PurchaseState: Equatable {
    
    case idle
    case loading
    case success
    case failed(String)
}
