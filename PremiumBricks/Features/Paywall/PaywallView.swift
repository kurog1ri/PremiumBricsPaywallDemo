import SwiftUI

struct PaywallView: View {
    var body: some View {
        VStack(spacing: 0) {
            Image("paywall_hero")
                .resizable()
                .scaledToFit()
                .accessibilityHidden(true)

            Text("paywall.title")
                .font(.title2.bold())
                .foregroundStyle(Color("PaywallTitle"))

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("PaywallBackground"))
        .ignoresSafeArea(edges: .top)
    }
}

struct PaywallView_Previews: PreviewProvider {
    static var previews: some View {
        PaywallView()
    }
}
