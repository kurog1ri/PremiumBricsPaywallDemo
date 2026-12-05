import SwiftUI

struct PaywallPlanCard: View {
    // MARK: - Properties

    let plan: SubscriptionPlan
    let isSelected: Bool
    let onSelect: () -> Void

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .body) private var titleSize = 17.0
    @ScaledMetric(relativeTo: .footnote) private var subtitleSize = 13.0
    @ScaledMetric(relativeTo: .caption2) private var badgeSize = 10.0

    // MARK: - Body

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: 12)

        Button(action: onSelect) {
            HStack(spacing: 8) {
                selectionIndicator

                planLayout {
                    details
                        .frame(maxWidth: .infinity, alignment: .leading)

                    Text(plan.price)
                        .font(.system(size: titleSize, weight: .semibold))
                        .foregroundStyle(Color(.appGrayOne))
                        .fixedSize(horizontal: true, vertical: false)
                }
            }
            .padding(12)
            .background(Color(.appWhite), in: shape)
            .overlay {
                if isSelected {
                    shape.strokeBorder(Color(.appBlue), lineWidth: 2)
                }
            }
            .contentShape(shape)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    // MARK: - Plan Details

    private var details: some View {
        VStack(alignment: .leading, spacing: 2) {
            planLayout {
                Text(plan.title)
                    .font(.system(size: titleSize, weight: .semibold))
                    .foregroundStyle(Color(.appGrayOne))

                if plan == .yearly {
                    bestValueBadge
                }
            }
            .frame(minHeight: 22)

            planLayout {
                Text(plan.subtitle)

                if plan == .yearly {
                    if !dynamicTypeSize.isAccessibilitySize {
                        Rectangle()
                            .fill(Color(.appGrayThree))
                            .frame(width: 1, height: 14)
                            .accessibilityHidden(true)
                    }

                    Text("paywall.plan.yearly.savings")
                }
            }
            .font(.system(size: subtitleSize))
            .foregroundStyle(Color(.appGrayThree))
            .frame(minHeight: plan == .yearly ? 20 : 18)
        }
        .fixedSize(horizontal: false, vertical: true)
    }

    private var planLayout: AnyLayout {
        if dynamicTypeSize.isAccessibilitySize {
            AnyLayout(VStackLayout(alignment: .leading, spacing: 4))
        } else {
            AnyLayout(HStackLayout(spacing: 8))
        }
    }

    // MARK: - Indicators

    private var selectionIndicator: some View {
        Image(isSelected ? .paywallPlanSelected : .paywallPlanUnselected)
            .resizable()
            .scaledToFit()
            .frame(width: 24, height: 24)
            .accessibilityHidden(true)
    }

    private var bestValueBadge: some View {
        Text("paywall.plan.yearly.badge")
            .font(.system(size: badgeSize, weight: .semibold))
            .foregroundStyle(Color(.appWhite))
            .frame(minHeight: 14)
            .padding(.horizontal, 8)
            .padding(.vertical, 2)
            .background(Color(.appGreen), in: RoundedRectangle(cornerRadius: 6))
    }
}
