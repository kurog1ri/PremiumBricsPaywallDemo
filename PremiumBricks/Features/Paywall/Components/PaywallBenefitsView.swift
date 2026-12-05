import SwiftUI

struct PaywallBenefitsView: View {
    // MARK: - Properties

    let benefits: [PaywallBenefit]

    @ScaledMetric(relativeTo: .subheadline) private var contentWidth = 291.0

    // MARK: - Body

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(benefits) { benefit in
                PaywallBenefitRow(benefit: benefit)
            }
        }
        .frame(maxWidth: contentWidth, alignment: .leading)
    }
}

// MARK: - Benefit Row

private struct PaywallBenefitRow: View {
    let benefit: PaywallBenefit

    @ScaledMetric(relativeTo: .subheadline) private var fontSize = 15.0

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(benefit.icon)
                .resizable()
                .scaledToFit()
                .frame(width: 32, height: 32)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 0) {
                Text(benefit.title)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color(.appBlack))
                    .frame(minHeight: 20)

                Text(benefit.subtitle)
                    .foregroundStyle(Color(.appGrayThree))
                    .frame(minHeight: 20)
            }
            .font(.system(size: fontSize))
            .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }
}
