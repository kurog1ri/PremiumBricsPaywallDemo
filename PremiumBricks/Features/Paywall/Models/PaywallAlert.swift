import SwiftUI

enum PaywallAlert {
    case purchase(SubscriptionPlan)
    case restore
    case close

    // MARK: - Localized Copy

    var title: LocalizedStringKey {
        switch self {
        case .purchase(let plan): plan.actionTitle
        case .restore: "paywall.footer.restorePurchases"
        case .close: "paywall.accessibility.close"
        }
    }

    var message: LocalizedStringKey {
        switch self {
        case .purchase(.monthly): "paywall.alert.monthlyPurchase"
        case .purchase(.yearly): "paywall.alert.yearlyPurchase"
        case .restore: "paywall.alert.restore"
        case .close: "paywall.alert.close"
        }
    }
}
