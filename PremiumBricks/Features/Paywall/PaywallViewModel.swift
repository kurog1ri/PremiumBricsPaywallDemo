import Combine

@MainActor
final class PaywallViewModel: ObservableObject {
    // MARK: - State

    @Published private(set) var selectedPlan: SubscriptionPlan = .monthly

    // MARK: - Actions

    func select(_ plan: SubscriptionPlan) {
        selectedPlan = plan
    }

    func continueWithSelectedPlan() -> PaywallAlert {
        .purchase(selectedPlan)
    }
}
