import SwiftUI

struct PaywallView: View {
    @ScaledMetric(relativeTo: .title2) private var titleSize = 22.0
    @ScaledMetric(relativeTo: .subheadline) private var subtitleSize = 15.0
    @ScaledMetric(relativeTo: .subheadline) private var benefitsWidth = 291.0

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                hero

                VStack(spacing: 20) {
                    introduction
                    benefits
                }
                .padding(.horizontal, 28)
                .padding(.bottom, 24)
            }
            .frame(maxWidth: .infinity)
        }
        .scrollIndicators(.hidden)
        .ignoresSafeArea(.container, edges: .top)
        .background(Color("PaywallBackground").ignoresSafeArea())
        .preferredColorScheme(.light)
    }

    // MARK: - Hero and introduction

    private var hero: some View {
        Image("paywall_hero")
            .resizable()
            .scaledToFit()
            .accessibilityHidden(true)
            // The title sits over the fade at the bottom of the artwork.
            .padding(.bottom, -51)
    }

    private var introduction: some View {
        VStack(spacing: 4) {
            Text("paywall.title")
                .font(.system(size: titleSize, weight: .bold))
                .tracking(-0.26)
                .foregroundStyle(Color("PaywallTitle"))
                .frame(minHeight: 28)
                .accessibilityAddTraits(.isHeader)

            Text("paywall.subtitle")
                .font(.system(size: subtitleSize))
                .tracking(-0.23)
                .foregroundStyle(Color("PaywallSecondaryText"))
                .lineSpacing(2)
                .padding(.vertical, 1)
        }
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: - Benefits

    private var benefits: some View {
        VStack(alignment: .leading, spacing: 12) {
            PaywallBenefitRow(
                icon: "paywall_benefit_pieces",
                title: "paywall.benefit.pieces.title",
                subtitle: "paywall.benefit.pieces.subtitle"
            )
            PaywallBenefitRow(
                icon: "paywall_benefit_shipping",
                title: "paywall.benefit.shipping.title",
                subtitle: "paywall.benefit.shipping.subtitle"
            )
            PaywallBenefitRow(
                icon: "paywall_benefit_guides",
                title: "paywall.benefit.guides.title",
                subtitle: "paywall.benefit.guides.subtitle"
            )
            PaywallBenefitRow(
                icon: "paywall_benefit_cancellation",
                title: "paywall.benefit.cancellation.title",
                subtitle: "paywall.benefit.cancellation.subtitle"
            )
        }
        .frame(maxWidth: benefitsWidth, alignment: .leading)
    }
}

private struct PaywallBenefitRow: View {
    let icon: String
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey

    @ScaledMetric(relativeTo: .subheadline) private var fontSize = 15.0

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(icon)
                .resizable()
                .scaledToFit()
                .frame(width: 32, height: 32)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 0) {
                Text(title)
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
                    .frame(minHeight: 20)
                Text(subtitle)
                    .foregroundStyle(Color("PaywallSecondaryText"))
                    .frame(minHeight: 20)
            }
            .font(.system(size: fontSize))
            .tracking(-0.23)
            .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }
}

struct PaywallView_Previews: PreviewProvider {
    static var previews: some View {
        PaywallView()
    }
}
