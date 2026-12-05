# Premium Bricks

Premium Bricks is a single-screen SwiftUI paywall based on a Figma design. Purchase, restore, and legal actions are simulated. The app uses system frameworks only.

## Screenshots

| Monthly | Yearly |
| :---: | :---: |
| <img src="docs/screenshots/monthly.jpg" width="260" alt="Paywall with Monthly selected and the Start Free Trial button"> | <img src="docs/screenshots/yearly.jpg" width="260" alt="Paywall with Yearly selected and the Continue button"> |

## Run locally

Open `PremiumBricks.xcodeproj` in Xcode 26 or later and run the `PremiumBricks` scheme on an iPhone simulator. The app targets iOS 16 and later and opens directly to the paywall.

## Architecture

I chose **MVVM** to keep plan selection and purchase simulation independent of the layout. `PaywallViewModel` owns the selected plan and returns the simulated purchase result. `PaywallView` renders that state, composes the UI components, and presents alerts and sheets.

## AI assistance

- I delegated the SwiftUI layout, project organization, and initial simulator checks to Codex. I provided my iOS development skills to guide folder structure, typed asset usage, and localization.
- I checked the layout and interactions in the simulator against Figma and reviewed each iteration before approving its commit.
- The first AI-generated alert binding updated the ViewModel during a SwiftUI view update. We fixed the warning by moving alert presentation state into the view.
