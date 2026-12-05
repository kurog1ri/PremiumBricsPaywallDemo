import SwiftUI

struct PaywallFooterView: View {
    // MARK: - Properties

    let onRestore: () -> Void
    let onTerms: () -> Void
    let onPrivacy: () -> Void

    @ScaledMetric(relativeTo: .caption) private var conditionsSize = 12.0
    @ScaledMetric(relativeTo: .footnote) private var actionSize = 13.0

    // MARK: - Body

    var body: some View {
        VStack(spacing: 7) {
            renewalConditions

            ViewThatFits(in: .horizontal) {
                HStack(spacing: 8) {
                    actions
                }
                .fixedSize(horizontal: true, vertical: false)

                VStack(spacing: 0) {
                    actions
                }
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Renewal Conditions

    private var renewalConditions: some View {
        VStack(spacing: 0) {
            Text("paywall.footer.renewal")
                .frame(minHeight: 16)

            Text("paywall.footer.cancellation")
                .frame(minHeight: 16)
        }
        .font(.system(size: conditionsSize))
        .foregroundStyle(Color(.appGrayThree))
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: - Actions

    @ViewBuilder
    private var actions: some View {
        footerButton("paywall.footer.restorePurchases", action: onRestore)
        footerButton("paywall.footer.termsOfUse", action: onTerms)
        footerButton("paywall.footer.privacyPolicy", action: onPrivacy)
    }

    private func footerButton(_ title: LocalizedStringKey, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: actionSize))
                .foregroundStyle(Color(.appBlue))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .frame(minHeight: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
