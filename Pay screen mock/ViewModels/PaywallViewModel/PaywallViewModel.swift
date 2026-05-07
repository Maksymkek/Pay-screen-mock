//
//  PaywallViewModel.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

internal import Combine
import Foundation

@MainActor
final class PaywallViewModel: ObservableObject {

    @Published var state: PaywallViewState
    @Published var plans: [SubscriptionPlan] = []
    private let purchaseService: PurchaseServiceProtocol
    private var hasPreparedScreen = false

    init(purchaseService: PurchaseServiceProtocol) {
        self.purchaseService = purchaseService
        self.state = PaywallViewState(
            purchaseState: .idle,
            screenState: .loading
        )
    }

    func selectPlan(_ plan: SubscriptionPlan) {
        state = state.copyWith(selectedPlan: plan)
    }

    func prepareScreen() async {
        await fetchPlans()
    }

    func prepareScreenIfNeeded() async {
        guard !hasPreparedScreen else { return }
        hasPreparedScreen = true
        await fetchPlans()
    }

    private func fetchPlans() async {
        state =
            state
            .copyWith(screenState: .loading)
        do {
            plans = try await purchaseService.fetchPlans()
            state =
                state
                .copyWith(selectedPlan: plans.first, screenState: .idle)
        } catch {
            state =
                state
                .copyWith(
                    screenState:
                        .failed(
                            "Failed to load subscription plans. \(error.localizedDescription)"
                        )
                )
        }
    }

    func purchase() async {
        guard state.purchaseState != .loading else { return }
        state = state.copyWith(purchaseState: .loading)

        guard let selectedPlan = state.selectedPlan else {
            state = state.copyWith(
                purchaseState: .failed("Please select a subscription plan.")
            )
            return
        }
        do {
            try await purchaseService.purchase(plan: selectedPlan)
            state = state.copyWith(purchaseState: .success)
        } catch {
            state = state.copyWith(
                purchaseState: .failed(error.localizedDescription)
            )
        }
    }

    func restorePurchases() async {
        guard state.purchaseState != .loading else { return }
        state = state.copyWith(purchaseState: .loading)
        do {
            try await purchaseService.restorePurchases()
            state = state.copyWith(purchaseState: .success)
        } catch {
            state =
                state
                .copyWith(
                    purchaseState: .failed(error.localizedDescription),
                )
        }
    }

    func clearError() {
        if case .failed = state.purchaseState {
            state = state.copyWith(purchaseState: .idle)
        }
    }
}
