//
//  PaywallScreen.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//
import SwiftUI

struct PaywallScreen: View {

    @StateObject var viewModel: PaywallViewModel
    @State private var paywallAlert: PaywallAlert?
    @State private var showAlert: Bool = false
    var isPurchaseLoading: Bool {
        if case .loading = viewModel.state.purchaseState { return true }
        return false
    }

    init(viewModel: PaywallViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        ZStack(alignment: .top) {
            switch viewModel.state.screenState {
            case .loading:
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

            case .failed(let message):
                VStack(spacing: 12) {
                    Text(message).multilineTextAlignment(.center)
                    Button("Retry") {
                        Task { await viewModel.prepareScreen() }
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            case .idle:
                mainContent
                bottomBar
                navigationBar
            }

        }
        .background(.appBackground)
        .task {
            await viewModel.prepareScreenIfNeeded()
        }
        .alert(paywallAlert?.title ?? "", isPresented: $showAlert) {
            Button("OK") {
                 viewModel.clearError()
            }
        } message: {
            Text(paywallAlert?.message ?? "")
        }
        .overlay {
            if isPurchaseLoading {
                ZStack {
                    Color.black.opacity(0.2)
                        .ignoresSafeArea()
                    ProgressView("Operation in progress...")
                        .padding(16)
                        .background(.thinMaterial)
                        .cornerRadius(12)
                }
            }
        }
        .onChange(of: viewModel.state.purchaseState) { purchaseState in
            showAlert = true
            switch purchaseState {
            case .success:
                paywallAlert = PaywallAlert(
                    title: "Success",
                    message: "Operation is completed."
                )
            case .failed(let message):
                paywallAlert = PaywallAlert(
                    title: "Error",
                    message: message
                )

            default:
                paywallAlert = nil
                showAlert = false
            }
        }
    }

    @ViewBuilder
    private var mainContent: some View {
        ScrollView {
            VStack {
                ZStack(alignment: .bottom, ) {
                    Image("toys_background")
                        .resizable()
                        .scaledToFit()
                    LinearGradient(
                        colors: [
                            .clear,
                            .appBackground.opacity(1),
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: 50)
                }
                Spacer()
            }.offset(y: -22)

            VStack(spacing: 24) {
                VStack(spacing: 20) {
                    VStack(spacing: 4) {
                        Text("Premium Bricks").font(
                            .system(size: 22, weight: .bold)
                        )
                        Text(
                            "A curated crate of LEGO pieces, delivered to your door every month."
                        )
                        .lineLimit(2)
                        .font(.system(size: 15, weight: .regular))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                    }

                    // .padding(.bottom, 20)
                    VStack(alignment: .leading, spacing: 12) {
                        InfoCard(
                            title: "500+ curated pieces",
                            description: "Hand-picked for each build set",
                            imageName: "piece_image"
                        )
                        InfoCard(
                            title: "Free shipping, monthly",
                            description: "New crate at your door every month",
                            imageName: "truck_image"
                        )
                        InfoCard(
                            title: "Exclusive build guides",
                            description: "Step-by-step in the companion app",
                            imageName: "guide_image"
                        )
                        InfoCard(
                            title: "Cancel anytime",
                            description: "No questions, no fees",
                            imageName: "done_image"
                        )
                    }
                }.padding(.horizontal, 20)
                VStack(spacing: 12) {
                    ForEach(viewModel.plans) { plan in
                        SubscriptionPlanCard(
                            plan: plan,
                            isSelected: viewModel.state.selectedPlan == plan
                        ).onTapGesture {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                viewModel.selectPlan(plan)
                            }
                        }

                    }
                    VStack(spacing: 6) {
                        Button {
                            Task {
                                await viewModel.purchase()
                            }
                        } label: {
                            Text(
                                viewModel.state.selectedPlan?.trialPeriod != nil
                                    ? "Start Free Trial" : "Continue"
                            )
                            .frame(maxWidth: .infinity).padding(
                                .vertical,
                                16
                            )
                            .background(Color.blue)
                            .foregroundColor(.white).font(
                                .system(size: 17, weight: .semibold)
                            )
                            .cornerRadius(12)
                        }
                        .disabled(isPurchaseLoading)
                        Text(
                            "Auto-renews at the price above until canceled in Settings Cancel at least 24h before renewal."
                        )
                        .font(.system(size: 12, weight: .regular))
                        .foregroundStyle(.appGray).multilineTextAlignment(
                            .center
                        )
                    }

                }

            }.padding(.horizontal, 20).offset(y: -80)
        }.ignoresSafeArea().scrollDisabled(true)
    }

    @ViewBuilder
    private var bottomBar: some View {
        VStack {
            Spacer()
            HStack {
                Button("Restore purchases") {
                    Task {
                        await viewModel.restorePurchases()
                    }
                }
                Spacer()
                NavigationLink("Terms of Use") {
                    Text("Terms of Use")
                }
                Spacer()
                NavigationLink("Privacy Policy") {
                    Text("Privacy Policy")
                }
            }.font(.system(size: 13, weight: .regular)).padding(
                .horizontal,
                20
            )
            .padding(.top, 12).background(
                .appBackground
            )
        }
    }

    @ViewBuilder
    private var navigationBar: some View {
        HStack {
            Spacer()
            Button(action: {
            }) {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 32))
                    .foregroundStyle(.appGray.opacity(0.8))
                    .padding(.trailing, 16)
            }
        }
    }
}

private struct PaywallAlert: Identifiable {
    let id = UUID()
    let title: String
    let message: String
}

#Preview {
    NavigationStack {
        PaywallScreen(
            viewModel: PaywallViewModel(
                purchaseService: MockPurchaseService()
            )
        )
    }
}
