import SwiftUI

struct PaywallView: View {
    // MARK: - State

    @StateObject private var viewModel = PaywallViewModel()

    // MARK: - Body

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 20) {
                    PaywallHeaderView()

                    PaywallBenefitsView(benefits: PaywallBenefit.all)
                        .padding(.horizontal, 28)
                }

                PaywallPlansView(
                    selectedPlan: viewModel.selectedPlan,
                    onSelect: viewModel.select
                )
                .padding(.horizontal, 16)
            }
            .padding(.bottom, 24)
            .frame(maxWidth: .infinity)
        }
        .scrollIndicators(.hidden)
        .ignoresSafeArea(.container, edges: .top)
        .background(Color(.appGrayFour).ignoresSafeArea())
        .preferredColorScheme(.light)
    }
}

// MARK: - Preview

struct PaywallView_Previews: PreviewProvider {
    static var previews: some View {
        PaywallView()
    }
}
