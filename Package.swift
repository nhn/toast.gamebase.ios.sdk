// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Gamebase",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "Gamebase",
            targets: ["_Gamebase"]
        ),
        .library(
            name: "GamebasePushAdapter",
            targets: ["_GamebasePushAdapter"]
        ),
        .library(
            name: "GamebaseAuthAppleidAdapter",
            targets: ["_GamebaseAuthAppleidAdapter"]
        ),
        .library(
            name: "GamebaseAuthGamecenterAdapter",
            targets: ["_GamebaseAuthGamecenterAdapter"]
        ),
        .library(
            name: "GamebaseAuthHangamejpAdapter",
            targets: ["_GamebaseAuthHangamejpAdapter"]
        ),
        .library(
            name: "GamebaseAuthHangamejpemailAdapter",
            targets: ["_GamebaseAuthHangamejpemailAdapter"]
        ),
        .library(
            name: "GamebaseAuthSteamAdapter",
            targets: ["_GamebaseAuthSteamAdapter"]
        ),
        .library(
            name: "GamebaseAuthTwitterAdapter",
            targets: ["_GamebaseAuthTwitterAdapter"]
        ),
        .library(
            name: "GamebaseAuthHangameAdapter",
            targets: ["_GamebaseAuthHangameAdapter"]
        ),
        .library(
            name: "GamebasePurchaseIAPAdapter",
            targets: ["_GamebasePurchaseIAPAdapter"]
        ),
        .library(
            name: "GamebasePurchasePayChorusAdapter",
            targets: ["_GamebasePurchasePayChorusAdapter"]
        ),
        .library(
            name: "GamebaseAuthNaverAdapter",
            targets: ["_GamebaseAuthNaverAdapter"]
        ),
        .library(
            name: "GamebaseAuthFacebookAdapter",
            targets: ["_GamebaseAuthFacebookAdapter"]
        ),
        .library(
            name: "GamebaseAuthGoogleAdapter",
            targets: ["_GamebaseAuthGoogleAdapter"]
        ),
        .library(
            name: "GamebaseAuthPaycoAdapter",
            targets: ["_GamebaseAuthPaycoAdapter"]
        ),
        .library(
            name: "GamebaseAuthWeiboAdapter",
            targets: ["_GamebaseAuthWeiboAdapter"]
        ),
        .library(
            name: "GamebaseAuthLineAdapter",
            targets: ["_GamebaseAuthLineAdapter"]
        ),
        .library(
            name: "GamebaseAuthKakaogameAdapter",
            targets: ["_GamebaseAuthKakaogameAdapter"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/nhn/nhncloud.ios.sdk", exact: "1.11.0"),
        .package(url: "https://github.com/nhn/nhncloud.iap.ios.sdk.storekit1", .upToNextMinor(from: "1.11.1")),
        .package(url: "https://github.com/nhn/techorus.payment.ios.sdk", .upToNextMinor(from: "0.7.2")),
        .package(url: "https://github.com/naver/naveridlogin-sdk-ios-swift", exact: "5.2.1"),
        .package(url: "https://github.com/line/line-sdk-ios-swift", exact: "5.17.0"),
        .package(url: "https://github.com/meta/facebook-ios-sdk", exact: "18.1.1"),
        .package(url: "https://github.com/google/GoogleSignIn-iOS", exact: "10.1.0"),
        .package(url: "https://devrepo.kakaogames.com/repository/spm-release/KakaoGameSDK.git", exact: "3.22.1-kakao")
    ],
    targets: [
        .target(
            name: "_Gamebase",
            dependencies: [
                "Gamebase",
                .product(name: "NHNCloudCore", package: "nhncloud.ios.sdk"),
                .product(name: "NHNCloudLogger", package: "nhncloud.ios.sdk")
            ],
            resources: [
                .copy("Resources/Gamebase.bundle")
            ],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        .target(
            name: "_GamebasePushAdapter",
            dependencies: [
                "GamebasePushAdapter",
                "_Gamebase",
                .product(name: "NHNCloudPush", package: "nhncloud.ios.sdk")
            ]
        ),
        .target(
            name: "_GamebaseAuthAppleidAdapter",
            dependencies: [
                "GamebaseAuthAppleidAdapter",
                "_Gamebase"
            ]
        ),
        .target(
            name: "_GamebaseAuthGamecenterAdapter",
            dependencies: [
                "GamebaseAuthGamecenterAdapter",
                "_Gamebase"
            ]
        ),
        .target(
            name: "_GamebaseAuthHangamejpAdapter",
            dependencies: [
                "GamebaseAuthHangamejpAdapter",
                "_Gamebase"
            ]
        ),
        .target(
            name: "_GamebaseAuthHangamejpemailAdapter",
            dependencies: [
                "GamebaseAuthHangamejpemailAdapter",
                "_Gamebase"
            ]
        ),
        .target(
            name: "_GamebaseAuthSteamAdapter",
            dependencies: [
                "GamebaseAuthSteamAdapter",
                "_Gamebase"
            ]
        ),
        .target(
            name: "_GamebaseAuthTwitterAdapter",
            dependencies: [
                "GamebaseAuthTwitterAdapter",
                "_Gamebase"
            ]
        ),
        .target(
            name: "_GamebaseAuthHangameAdapter",
            dependencies: [
                "GamebaseAuthHangameAdapter",
                "_Gamebase"
            ]
        ),
        .target(
            name: "_GamebasePurchaseIAPAdapter",
            dependencies: [
                "GamebasePurchaseIAPAdapter",
                "_Gamebase",
                .product(name: "NHNCloudIAP", package: "nhncloud.iap.ios.sdk.storekit1")
            ]
        ),
        .target(
            name: "_GamebasePurchasePayChorusAdapter",
            dependencies: [
                "GamebasePurchasePayChorusAdapter",
                "_Gamebase",
                .product(name: "PayChorusPayment", package: "techorus.payment.ios.sdk")
            ]
        ),
        .target(
            name: "_GamebaseAuthNaverAdapter",
            dependencies: [
                "GamebaseAuthNaverAdapter",
                "_Gamebase",
                .product(name: "NidThirdPartyLogin", package: "naveridlogin-sdk-ios-swift")
            ]
        ),
        .target(
            name: "_GamebaseAuthFacebookAdapter",
            dependencies: [
                "GamebaseAuthFacebookAdapter",
                "_Gamebase",
                .product(name: "FacebookLogin", package: "facebook-ios-sdk")
            ]
        ),
        .target(
            name: "_GamebaseAuthGoogleAdapter",
            dependencies: [
                "GamebaseAuthGoogleAdapter",
                "_Gamebase",
                .product(name: "GoogleSignIn", package: "GoogleSignIn-iOS")
            ]
        ),
        .target(
            name: "_GamebaseAuthPaycoAdapter",
            dependencies: [
                "GamebaseAuthPaycoAdapter",
                "_Gamebase",
                "PIDThirdPartyAuth"
            ]
        ),
        .target(
            name: "_GamebaseAuthWeiboAdapter",
            dependencies: [
                "GamebaseAuthWeiboAdapter",
                "_Gamebase",
                "WeiboSDK"
            ]
        ),
        .target(
            name: "_GamebaseAuthLineAdapter",
            dependencies: [
                "GamebaseAuthLineAdapter",
                "_Gamebase",
                .product(name: "LineSDK", package: "line-sdk-ios-swift")
            ]
        ),
        .target(
            name: "_GamebaseAuthKakaogameAdapter",
            dependencies: [
                "GamebaseAuthKakaogameAdapter",
                "_Gamebase",
                .product(name: "KakaoGameKakao", package: "KakaoGameSDK")
            ]
        ),
        .binaryTarget(
            name: "Gamebase",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/Gamebase-2.85.0.zip",
            checksum: "0b5e1d9f013a040dc5c2b4b976b576eeb2c5b591ecc86764bd87f18fd1b40828"
        ),
        .binaryTarget(
            name: "GamebasePushAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebasePushAdapter-2.85.0.zip",
            checksum: "ff137b8bb92b3daa5bd215e855defe6928c1982f448008f1dcaf65deec0e0823"
        ),
        .binaryTarget(
            name: "GamebaseAuthAppleidAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthAppleidAdapter-2.85.0.zip",
            checksum: "b81c08ee6893a54580e7934328df8033afdda5ccdbc4d784c5964e75d10c5958"
        ),
        .binaryTarget(
            name: "GamebaseAuthGamecenterAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthGamecenterAdapter-2.85.0.zip",
            checksum: "b5fb8a98d5c0de9ca9888061a18809a9ae14a789f6de14664c5672cf5e7b5382"
        ),
        .binaryTarget(
            name: "GamebaseAuthHangamejpAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthHangamejpAdapter-2.85.0.zip",
            checksum: "37e47ff9b35a4dbbdbe9ebf83eedeb2881dfa34021090fc0966d9b2820a2e352"
        ),
        .binaryTarget(
            name: "GamebaseAuthHangamejpemailAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthHangamejpemailAdapter-2.85.0.zip",
            checksum: "f3c4ca515df806ab6bce54e2e8cb9e51d033db53898f5b8cf76f6d722425c8f5"
        ),
        .binaryTarget(
            name: "GamebaseAuthSteamAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthSteamAdapter-2.85.0.zip",
            checksum: "1b506504f8ed8b060267aaeacd5f89dd5a8279425ed20033565b879ded23e9eb"
        ),
        .binaryTarget(
            name: "GamebaseAuthTwitterAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthTwitterAdapter-2.85.0.zip",
            checksum: "bfeb6a76d33ac5350bb760a5be1e9bfaa0040f95b60cb3285f89ac9a181766d3"
        ),
        .binaryTarget(
            name: "GamebaseAuthHangameAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthHangameAdapter-2.85.0.zip",
            checksum: "e8089e533e92fd084b824131bfd64e9cd834cdcf28f6d7085ac94b201bd4bddf"
        ),
        .binaryTarget(
            name: "GamebasePurchaseIAPAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebasePurchaseIAPAdapter-2.85.0.zip",
            checksum: "917549f31b02ea2bc22cd818f8846e2bb30067f0ac5a48334d97e4bd34a14445"
        ),
        .binaryTarget(
            name: "GamebasePurchasePayChorusAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebasePurchasePayChorusAdapter-2.85.0.zip",
            checksum: "c00acd2e3b5c33184e01b8a053eb4c0435af4ad41877eed6fe04e957d7492525"
        ),
        .binaryTarget(
            name: "GamebaseAuthNaverAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthNaverAdapter-2.85.0.zip",
            checksum: "4ed65e4b63c6650000afbb60323cbed1f2b134c71f2d540bbed094e63166e839"
        ),
        .binaryTarget(
            name: "GamebaseAuthFacebookAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthFacebookAdapter-2.85.0.zip",
            checksum: "9b7e852090c84a0138d32858f62d2d74a250440dee2e0586070fbae683e0cd5e"
        ),
        .binaryTarget(
            name: "GamebaseAuthGoogleAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthGoogleAdapter-2.85.0.zip",
            checksum: "480cd7786c65c3982f07de3b5da88129c06da9a4356f573539a7b9e175d486b4"
        ),
        .binaryTarget(
            name: "GamebaseAuthPaycoAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthPaycoAdapter-2.85.0.zip",
            checksum: "5b4e1b01d0c73e28ef5404277c9e16ae0aa03ecf7a98fd077da424a96b1973ab"
        ),
        .binaryTarget(
            name: "PIDThirdPartyAuth",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthExternalPaycoIDSDK-1.5.14.zip",
            checksum: "34ce5dd71d31840013418d3ee8b8330c4f3b997b85bda76ce5578e0a9f52d31c"
        ),
        .binaryTarget(
            name: "GamebaseAuthWeiboAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthWeiboAdapter-2.85.0.zip",
            checksum: "49698890d4a83d561066a07ae4aed26d8e9618ab1a8f480cb9f3f57a67695812"
        ),
        .binaryTarget(
            name: "WeiboSDK",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthExternalWeiboSDK-3.4.2.zip",
            checksum: "6dcd27fd6c90a0823a0c6e7def0b8180b0e90d58f0a8a564a587fc5f15dee600"
        ),
        .binaryTarget(
            name: "GamebaseAuthLineAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthLineAdapter-2.85.0.zip",
            checksum: "a973bc5324c4671f120102be68e8311699227d203a1be1d4de96ddb079fc02df"
        ),
        .binaryTarget(
            name: "GamebaseAuthKakaogameAdapter",
            url: "https://github.com/nhn/toast.gamebase.ios.sdk/releases/download/2.85.0/GamebaseAuthKakaogameAdapter-2.85.0.zip",
            checksum: "7bcd4fb31953695cac35f77d72d24f370a644546214ec4c2476d77a01c53edd6"
        )
    ]
)
