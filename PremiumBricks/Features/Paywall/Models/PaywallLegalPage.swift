import SwiftUI

enum PaywallLegalPage: Identifiable {
    case terms
    case privacy

    var id: Self { self }

    // MARK: - Localized Copy

    var title: LocalizedStringKey {
        switch self {
        case .terms: "paywall.footer.termsOfUse"
        case .privacy: "paywall.footer.privacyPolicy"
        }
    }

    var message: LocalizedStringKey {
        switch self {
        case .terms: "paywall.legal.termsOfUse"
        case .privacy: "paywall.legal.privacyPolicy"
        }
    }
}
