import SwiftUI

enum SubscriptionPlan: CaseIterable, Identifiable {
    case yearly
    case monthly

    var id: Self { self }

    // MARK: - Localized Copy

    var title: LocalizedStringKey {
        switch self {
        case .yearly: "paywall.plan.yearly.title"
        case .monthly: "paywall.plan.monthly.title"
        }
    }

    var price: LocalizedStringKey {
        switch self {
        case .yearly: "paywall.plan.yearly.price"
        case .monthly: "paywall.plan.monthly.price"
        }
    }

    var subtitle: LocalizedStringKey {
        switch self {
        case .yearly: "paywall.plan.yearly.monthlyEquivalent"
        case .monthly: "paywall.plan.monthly.subtitle"
        }
    }

    var actionTitle: LocalizedStringKey {
        switch self {
        case .yearly: "paywall.cta.continue"
        case .monthly: "paywall.cta.startFreeTrial"
        }
    }
}
