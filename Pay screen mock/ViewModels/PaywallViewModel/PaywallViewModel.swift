//
//  PaywallViewModel.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

import Foundation
internal import Combine

@MainActor
final class PaywallViewModel: ObservableObject {

    @Published var state: PaywallViewState
    private let purchaseService: PurchaseServiceProtocol
    @Published var plans: [SubscriptionPlan] = []

    init(purchaseService: PurchaseServiceProtocol) {
        self.purchaseService = purchaseService
        self.state = PaywallViewState( purchaseState: .loading)
    }

    func selectPlan(_ plan: SubscriptionPlan){
        state = state.copyWith(selectedPlan: plan)
    }
    
    func fetchPlans() async {
        state = state.copyWith(purchaseState: .loading)
        do {
            plans = try await purchaseService.fetchPlans()
            state = state
                .copyWith( selectedPlan: plans.first, purchaseState: .idle)
        }
        catch{
            state = state.copyWith(purchaseState: .failed("Failed to load plans. Please try again later."))
        }
    }

    func purchase() async{
        state = state.copyWith(purchaseState: .loading)
        if let selectedPlan = state.selectedPlan{
            do {
                try await purchaseService.purchase(plan: selectedPlan)
                state = state.copyWith(purchaseState: .idle)
            }
            catch{
                state = state.copyWith(purchaseState: .failed(error.localizedDescription))
            }
        }
        else {
            state = state.copyWith(purchaseState: .failed("Please select a subscription plan."))
        }
        
    }

    func restorePurchases(){}

    func openTerms(){}

    func openPrivacy(){}
}
