import SwiftUI

struct PaywallBenefit: Identifiable {
    let icon: ImageResource
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey

    var id: ImageResource { icon }
}

// MARK: - Paywall Content

extension PaywallBenefit {
    @MainActor
    static let all: [PaywallBenefit] = [
        PaywallBenefit(
            icon: .paywallBenefitPieces,
            title: "paywall.benefit.pieces.title",
            subtitle: "paywall.benefit.pieces.subtitle"
        ),
        PaywallBenefit(
            icon: .paywallBenefitShipping,
            title: "paywall.benefit.shipping.title",
            subtitle: "paywall.benefit.shipping.subtitle"
        ),
        PaywallBenefit(
            icon: .paywallBenefitGuides,
            title: "paywall.benefit.guides.title",
            subtitle: "paywall.benefit.guides.subtitle"
        ),
        PaywallBenefit(
            icon: .paywallBenefitCancellation,
            title: "paywall.benefit.cancellation.title",
            subtitle: "paywall.benefit.cancellation.subtitle"
        ),
    ]
}
