// Copyright © NHN Corp.
// All rights reserved.

import Foundation
import GamebaseAuthLineAdapter
import LineSDK
import UIKit

@objc(TCGBAuthLineSDKConnection)
final class TCGBAuthLineSDKConnection: NSObject, TCGBAuthLineConnecting {
    var isSetupFinished: Bool {
        return LoginManager.shared.isSetupFinished
    }

    var currentToken: TCGBAuthLineToken? {
        return AccessTokenStore.shared.current.map(Self.token(from:))
    }

    func setup(channelID: String) {
        LoginManager.shared.setup(channelID: channelID, universalLinkURL: nil)
    }

    func verifyToken(completion: @escaping @Sendable (TCGBAuthLineFailure?) -> Void) {
        API.Auth.verifyAccessToken { result in
            switch result {
            case .success:
                completion(nil)
            case .failure(let error):
                completion(Self.failure(from: error))
            }
        }
    }

    func fetchProfile(completion: @escaping @Sendable (Result<TCGBAuthLineProfile, TCGBAuthLineFailure>) -> Void) {
        API.getProfile { result in
            completion(result.map(Self.profile(from:)).mapError(Self.failure(from:)))
        }
    }

    func logout(completion: @escaping @Sendable (TCGBAuthLineFailure?) -> Void) {
        LoginManager.shared.logout { result in
            switch result {
            case .success:
                completion(nil)
            case .failure(let error):
                completion(Self.failure(from: error))
            }
        }
    }

    @MainActor
    func login(
        permissions: Set<String>,
        in viewController: UIViewController?,
        completion: @escaping (Result<TCGBAuthLineToken, TCGBAuthLineFailure>) -> Void
    ) {
        let loginPermissions = Set(permissions.map { LoginPermission(rawValue: $0) })
        _ = LoginManager.shared.login(permissions: loginPermissions, in: viewController) { result in
            completion(result.map { Self.token(from: $0.accessToken) }.mapError(Self.failure(from:)))
        }
    }

    @MainActor
    func open(_ app: UIApplication, url: URL?) -> Bool {
        return LoginManager.shared.application(app, open: url)
    }

    static func token(from accessToken: AccessToken) -> TCGBAuthLineToken {
        return TCGBAuthLineToken(
            value: accessToken.value,
            expiresAt: accessToken.expiresAt,
            email: accessToken.IDToken?.payload.email
        )
    }

    static func profile(from userProfile: UserProfile) -> TCGBAuthLineProfile {
        return TCGBAuthLineProfile(
            userID: userProfile.userID,
            displayName: userProfile.displayName,
            pictureURL: userProfile.pictureURL,
            statusMessage: userProfile.statusMessage
        )
    }

    static func failure(from error: LineSDKError) -> TCGBAuthLineFailure {
        return error.isUserCancelled ? .userCanceled : .other(sdkError: error)
    }
}
