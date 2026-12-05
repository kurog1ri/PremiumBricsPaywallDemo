import SwiftUI

struct PaywallLegalPageView: View {
    // MARK: - Properties

    @Environment(\.dismiss) private var dismiss

    let page: PaywallLegalPage

    // MARK: - Body

    var body: some View {
        NavigationStack {
            ScrollView {
                Text(page.message)
                    .foregroundStyle(Color(.appGrayOne))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
            }
            .background(Color(.appWhite).ignoresSafeArea())
            .navigationTitle(Text(page.title))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("paywall.legal.done") {
                        dismiss()
                    }
                }
            }
        }
        .tint(Color(.appBlue))
    }
}
