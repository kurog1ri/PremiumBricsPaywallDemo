import SwiftUI

struct PaywallPlansView: View {
    // MARK: - Properties

    let selectedPlan: SubscriptionPlan
    let onSelect: (SubscriptionPlan) -> Void
    let onContinue: () -> Void

    @ScaledMetric(relativeTo: .body) private var actionFontSize = 17.0

    // MARK: - Body

    var body: some View {
        VStack(spacing: 12) {
            VStack(spacing: 8) {
                ForEach(SubscriptionPlan.allCases) { plan in
                    PaywallPlanCard(
                        plan: plan,
                        isSelected: plan == selectedPlan,
                        onSelect: { onSelect(plan) }
                    )
                }
            }

            primaryAction
        }
    }

    // MARK: - Primary Action

    private var primaryAction: some View {
        let shape = RoundedRectangle(cornerRadius: 12)

        return Button(action: onContinue) {
            Text(selectedPlan.actionTitle)
                .font(.system(size: actionFontSize, weight: .semibold))
                .foregroundStyle(Color(.appWhite))
                .multilineTextAlignment(.center)
                .padding(.vertical, 16)
                .padding(.horizontal, 20)
                .frame(maxWidth: .infinity, minHeight: 54)
                .background(Color(.appBlue), in: shape)
                .contentShape(shape)
        }
        .buttonStyle(.plain)
    }
}
