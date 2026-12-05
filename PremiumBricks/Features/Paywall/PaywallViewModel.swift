import Combine

@MainActor
final class PaywallViewModel: ObservableObject {
    // MARK: - State

    @Published private(set) var selectedPlan: SubscriptionPlan = .monthly
    @Published private(set) var activeAlert: PaywallAlert?

    // MARK: - Actions

    func select(_ plan: SubscriptionPlan) {
        selectedPlan = plan
    }

    func continueWithSelectedPlan() {
        present(.purchase(selectedPlan))
    }

    func present(_ alert: PaywallAlert) {
        activeAlert = alert
    }

    func dismissAlert() {
        activeAlert = nil
    }
}
