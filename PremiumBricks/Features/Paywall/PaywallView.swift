import SwiftUI

struct PaywallView: View {
    // MARK: - State

    @StateObject private var viewModel = PaywallViewModel()
    @State private var legalPage: PaywallLegalPage?
    @State private var activeAlert: PaywallAlert?
    @State private var isAlertPresented = false

    // MARK: - Body

    var body: some View {
        GeometryReader { geometry in
            content(headerTopInset: geometry.safeAreaInsets.top)
        }
        .background(Color(.appGrayFour).ignoresSafeArea())
        .preferredColorScheme(.light)
        .sheet(item: $legalPage) { page in
            PaywallLegalPageView(page: page)
        }
        .alert(
            Text(activeAlert?.title ?? "paywall.title"),
            isPresented: $isAlertPresented,
            presenting: activeAlert
        ) { _ in
            Button("paywall.alert.ok", role: .cancel) {}
        } message: { alert in
            Text(alert.message)
        }
    }

    // MARK: - Content

    private func content(headerTopInset: CGFloat) -> some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 20) {
                    PaywallHeaderView(closeButtonTopInset: headerTopInset) {
                        showAlert(.close)
                    }

                    PaywallBenefitsView(benefits: PaywallBenefit.all)
                        .padding(.horizontal, 28)
                }

                VStack(spacing: 6) {
                    PaywallPlansView(
                        selectedPlan: viewModel.selectedPlan,
                        onSelect: viewModel.select,
                        onContinue: { showAlert(viewModel.continueWithSelectedPlan()) }
                    )

                    PaywallFooterView(
                        onRestore: { showAlert(.restore) },
                        onTerms: { legalPage = .terms },
                        onPrivacy: { legalPage = .privacy }
                    )
                }
                .padding(.horizontal, 16)
            }
            .padding(.bottom, 4)
            .frame(maxWidth: .infinity)
        }
        .scrollIndicators(.hidden)
        .ignoresSafeArea(.container, edges: .top)
    }

    // MARK: - Alert Presentation

    private func showAlert(_ alert: PaywallAlert) {
        activeAlert = alert
        isAlertPresented = true
    }
}

// MARK: - Preview

struct PaywallView_Previews: PreviewProvider {
    static var previews: some View {
        PaywallView()
    }
}
