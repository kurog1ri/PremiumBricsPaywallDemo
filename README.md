# Premium Bricks

Premium Bricks is a single-screen SwiftUI paywall built from a Figma design for an iOS engineering test task. The paywall appears immediately when the app launches.

## Run locally

1. Open `PremiumBricks.xcodeproj` in Xcode 26 or later.
2. Select the `PremiumBricks` scheme and an iPhone simulator running iOS 16 or later.
3. Press **Run** (`⌘R`).

The app uses SwiftUI and Combine, with no external packages.

## Architecture

The paywall uses MVVM. `PaywallViewModel` owns the selected plan and determines the simulated purchase result. `PaywallView` renders that state and manages alert and sheet presentation. The `Components` and `Models` folders keep the layout and paywall data easy to find within `Features/Paywall`. Images, named colors, and localized strings live in `Resources`.

MVVM keeps plan selection and purchase simulation independent of the screen layout while keeping the structure small enough for a single feature.

## Scope and assumptions

The assignment specifies the Figma layout and simulated interactions. It leaves the default selection, mock responses, and legal content up to the implementation.

- **Monthly** is selected on launch. Switch to **Yearly** to see the primary button change from **Start Free Trial** to **Continue**. Each button shows a plan-specific confirmation.
- **Restore Purchases** shows a simulated empty result. **×** confirms a simulated close and leaves the paywall available so the other actions can be tested.
- **Terms of Use** and **Privacy Policy** open sheets with sample legal copy.
- All actions respond immediately. The demo omits loading and error states, and it has no StoreKit integration.

## AI assistance

Codex assisted with the SwiftUI implementation, project organization, and simulator checks. During debugging, Xcode traced a SwiftUI warning to the original alert binding, which published a ViewModel change while SwiftUI dismissed the alert. Moving presentation state into the view addressed that cause. Both plan alerts, Restore Purchases, and the close alert were exercised on iPhone 18 Pro after the fix.
