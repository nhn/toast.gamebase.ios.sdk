# Gamebase SDK for iOS

This is the repository for distributing Gamebase SDK for iOS. For setup and API usage, see the [Gamebase iOS guide](https://docs.nhncloud.com/ko/Game/Gamebase/ko/ios-started/).

## Requirements

- iOS 15.0 or later
- Xcode 26.0 or later
- Swift 5 or later

## Installation

### Swift Package Manager

Swift Package Manager is supported from version 2.85.0.

1. In Xcode, select **File > Add Package Dependencies...** and enter the repository URL.

   ```
   https://github.com/nhn/toast.gamebase.ios.sdk
   ```

2. Select the version, then add `Gamebase` and the adapters you need to your app target.
3. Add `-ObjC` to **Build Settings > Other Linker Flags** of your app target.

| Product | Description |
|---|---|
| `Gamebase` | Gamebase core (required) |
| `GamebaseAuthAppleidAdapter` | Sign in with Apple |
| `GamebaseAuthFacebookAdapter` | Facebook login |
| `GamebaseAuthGamecenterAdapter` | Game Center login |
| `GamebaseAuthGoogleAdapter` | Google login |
| `GamebaseAuthKakaogameAdapter` | Kakao login |
| `GamebaseAuthLineAdapter` | LINE login |
| `GamebaseAuthNaverAdapter` | NAVER login |
| `GamebaseAuthPaycoAdapter` | PAYCO login |
| `GamebaseAuthSteamAdapter` | Steam login |
| `GamebaseAuthTwitterAdapter` | Twitter login |
| `GamebaseAuthWeiboAdapter` | Weibo login |
| `GamebasePurchaseIAPAdapter` | In-app purchase |
| `GamebasePushAdapter` | Push notifications |

### CocoaPods

New versions are no longer published to CocoaPods because [CocoaPods trunk became read-only on December 2, 2026](https://blog.cocoapods.org/CocoaPods-Specs-Repo/). The last version available on CocoaPods is 2.84.0. To install 2.85.0 or later, use Swift Package Manager.

You can still install 2.84.0 or earlier by adding `Gamebase` and the adapters you need to your `Podfile`.

```ruby
platform :ios, '15.0'

target 'YourApp' do
  pod 'Gamebase', '2.84.0'
  pod 'GamebaseAuthGoogleAdapter', '2.84.0'
  pod 'GamebasePurchaseIAPAdapter', '2.84.0'
  pod 'GamebasePushAdapter', '2.84.0'
end
```

## License

See [LICENSE.md](https://github.com/nhn/toast.gamebase.ios.sdk/blob/master/LICENSE.md).
