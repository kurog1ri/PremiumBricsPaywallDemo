import SwiftUI

struct PaywallHeaderView: View {
    // MARK: - Properties

    let closeButtonTopInset: CGFloat
    let onClose: () -> Void

    // MARK: - Layout

    private let artworkTopInset: CGFloat = 10
    private let artworkOverlap: CGFloat = 51

    @ScaledMetric(relativeTo: .title2) private var titleSize = 22.0
    @ScaledMetric(relativeTo: .subheadline) private var subtitleSize = 15.0

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            artwork

            introduction
                .padding(.horizontal, 28)
        }
        .overlay(alignment: .topTrailing) {
            closeButton
                .padding(.top, closeButtonTopInset)
                .padding(.trailing, 10)
        }
    }

    // MARK: - Artwork

    private var artwork: some View {
        Image(.paywallHero)
            .resizable()
            .scaledToFit()
            .accessibilityHidden(true)
            .padding(.top, artworkTopInset)
            .background(Color(.appWhite))
            .padding(.bottom, -artworkOverlap)
    }

    // MARK: - Close Button

    private var closeButton: some View {
        Button(action: onClose) {
            Image(.paywallClose)
                .resizable()
                .frame(width: 32, height: 32)
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text("paywall.accessibility.close"))
    }

    // MARK: - Introduction

    private var introduction: some View {
        VStack(spacing: 4) {
            Text("paywall.title")
                .font(.system(size: titleSize, weight: .bold))
                .foregroundStyle(Color(.appGrayTwo))
                .frame(minHeight: 28)
                .accessibilityAddTraits(.isHeader)

            Text("paywall.subtitle")
                .font(.system(size: subtitleSize))
                .foregroundStyle(Color(.appGrayThree))
                .lineSpacing(2)
                .padding(.vertical, 1)
        }
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
    }
}
