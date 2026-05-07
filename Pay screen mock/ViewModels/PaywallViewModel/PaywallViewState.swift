//
//  PaywallViewState.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

struct PaywallViewState {

    var selectedPlan: SubscriptionPlan?
    var purchaseState: PurchaseState
    var screenState: PaywallScreenState

    init(
        selectedPlan: SubscriptionPlan? = nil,
        purchaseState: PurchaseState = .idle,
        screenState: PaywallScreenState

    ) {
        self.selectedPlan = selectedPlan
        self.purchaseState = purchaseState
        self.screenState = screenState
    }

    func copyWith(
        selectedPlan: SubscriptionPlan?? = nil,
        purchaseState: PurchaseState? = nil,
        screenState: PaywallScreenState? = nil
    ) -> PaywallViewState {
        PaywallViewState(
            selectedPlan: selectedPlan ?? self.selectedPlan,
            purchaseState: purchaseState ?? self.purchaseState,
            screenState: screenState ?? self.screenState
        )
    }
}

enum PaywallScreenState: Equatable {
    case loading
    case idle
    case failed(String)
}

enum PurchaseState: Equatable {
    case idle
    case loading
    case success
    case failed(String)
}
