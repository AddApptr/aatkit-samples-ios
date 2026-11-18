# AATKit iOS samples

Sample apps showing how to integrate [AATKit](https://aatkit.gitbook.io/ios-integration) for iOS.

All samples live in one Xcode workspace - every sample app is a separate scheme that can be built and run on its own.

## Samples

| Sample | Scheme | Description | Documentation |
|---|---|---|---|
| Sticky banner | `StickyBanner` | Banner that stays in a fixed place on the screen and reloads automatically | [Sticky banner](https://aatkit.gitbook.io/ios-integration/formats/banner/sticky-banner) |
| Infeed banner - infeed API | `InfeedBanner` | Banners in a `UITableView` feed, each requested manually with `AATInfeedBannerPlacement` | [Infeed banner](https://aatkit.gitbook.io/ios-integration/formats/banner/infeed-banner) |
| Infeed banner - banner cache | `BannerCache` | Banners in a `UITableView` feed, served from a preloaded `AATBannerCache` | [Banner cache](https://aatkit.gitbook.io/ios-integration/formats/banner/banner-cache) |
| Infeed banner - static API | `StaticInfeedBanner` | One auto-reloading `AATStickyBannerPlacement` embedded in a `UITableView` feed | [Sticky banner](https://aatkit.gitbook.io/ios-integration/formats/banner/sticky-banner) |
| Fullscreen | `FullscreenSample` | Fullscreen (interstitial) ad with automatic reloading | [Fullscreen](https://aatkit.gitbook.io/ios-integration/formats/fullscreen-interstitial) |
| Start interstitial | `StartInterstitial` | Fullscreen ad shown after the launch screen | [Fullscreen](https://aatkit.gitbook.io/ios-integration/formats/fullscreen-interstitial) |
| Rewarded video | `RewardedVideoSample` | Rewarded video ad with automatic reloading | [Rewarded video](https://aatkit.gitbook.io/ios-integration/formats/rewarded-video) |
| App open | `AppOpenSampleApp` | App open ad shown when the app comes to the foreground | [AppOpen](https://aatkit.gitbook.io/ios-integration/formats/appopen-google) |
| Native ads | `NativeAdSamples` | Native ads rendered inside a `UITableView` feed, including Google native ad views | [Native ad](https://aatkit.gitbook.io/ios-integration/formats/native-ad) |
| Consent - managed | `AATManagedConsentSample` | `AATManagedConsent` with Google CMP (SourcePoint CMP as an alternative) - AATKit presents the consent dialog | [Consent](https://aatkit.gitbook.io/ios-integration/start/consent) |
| Consent - vendor | `AATVendorConsentSample` | `AATVendorConsent` - the app decides about the consent for each non-IAB ad network | [Consent](https://aatkit.gitbook.io/ios-integration/start/consent) |
| Consent - simple | `AATSimpleConsentSample` | `AATSimpleConsent` - one consent value passed to all non-IAB ad networks | [Consent](https://aatkit.gitbook.io/ios-integration/start/consent) |
| Consent - none | `AATNoConsentSample` | AATKit initialised without any consent handling | [Consent](https://aatkit.gitbook.io/ios-integration/start/consent) |
| SwiftUI | `AATSwiftUISampleApp` | Infeed banners, native and fullscreen ads in a SwiftUI app | [Formats](https://aatkit.gitbook.io/ios-integration/formats) |

## Setup

1. Clone the repository:
   ```bash
   git clone git@github.com:AddApptr/aatkit-samples-ios.git
   ```
2. Open `AATKitSamples.xcworkspace` in **Xcode** and wait for Swift Package Manager to resolve the packages.
3. Pick the sample in the scheme drop-down (e.g. `StickyBanner`) and run it on a simulator or a device. To run on a device, select your development team in the target's *Signing & Capabilities* tab.

The samples can also be built from the command line:

```bash
xcodebuild build -workspace AATKitSamples.xcworkspace -scheme StickyBanner -destination 'generic/platform=iOS Simulator'
```

Requirements: Xcode 16 or later and iOS 15.0 or later.

The samples run in AATKit test mode (`testModeAccountId`), so they show test ads out of the box. Remember to remove the test mode before publishing your own app.

## Project structure

- `AATKitSamples.xcworkspace` - the workspace that groups all sample projects
- `Dependencies/Package.swift` - local Swift package with AATKit and its ad networks, shared by every sample
- `<Sample>/<Project>.xcodeproj` - Xcode project of a sample group (e.g. `BannerSample/bannerSample.xcodeproj` contains the three banner apps)

### Updating AATKit

The AATKit version is declared in one place - change `aatkitVersion` in [`Dependencies/Package.swift`](Dependencies/Package.swift) and all samples will use it:

```swift
let aatkitVersion: Version = "3.18.0"
```

Then run *File > Packages > Resolve Package Versions* in Xcode.
