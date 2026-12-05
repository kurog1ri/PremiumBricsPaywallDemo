import SwiftUI

struct PaywallView: View {
    // MARK: - State

    @StateObject private var viewModel = PaywallViewModel()
    @State private var legalPage: PaywallLegalPage?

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
            Text(viewModel.activeAlert?.title ?? "paywall.title"),
            isPresented: isAlertPresented,
            presenting: viewModel.activeAlert
        ) { _ in
            Button("paywall.alert.ok", role: .cancel, action: viewModel.dismissAlert)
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
                        viewModel.present(.close)
                    }

                    PaywallBenefitsView(benefits: PaywallBenefit.all)
                        .padding(.horizontal, 28)
                }

                VStack(spacing: 6) {
                    PaywallPlansView(
                        selectedPlan: viewModel.selectedPlan,
                        onSelect: viewModel.select,
                        onContinue: viewModel.continueWithSelectedPlan
                    )

                    PaywallFooterView(
                        onRestore: { viewModel.present(.restore) },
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

    private var isAlertPresented: Binding<Bool> {
        Binding(
            get: { viewModel.activeAlert != nil },
            set: { if !$0 { viewModel.dismissAlert() } }
        )
    }
}

// MARK: - Preview

struct PaywallView_Previews: PreviewProvider {
    static var previews: some View {
        PaywallView()
    }
}
