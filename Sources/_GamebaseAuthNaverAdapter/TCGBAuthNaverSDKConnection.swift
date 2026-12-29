// Copyright © NHN Corp.
// All rights reserved.

import Foundation
import Gamebase
import GamebaseAuthNaverAdapter
import NidThirdPartyLogin
import UIKit

@objc(TCGBAuthNaverSDKConnection)
final class TCGBAuthNaverSDKConnection: NSObject, TCGBAuthNaverConnecting {
    var sdkVersion: String {
        return NidSDKVersion.current
    }

    func initialize(appName: String, clientId: String, clientSecret: String, urlScheme: String) {
        NidOAuth.shared.initialize(appName: appName, clientId: clientId, clientSecret: clientSecret, urlScheme: urlScheme)
        NidOAuth.shared.setLoginBehavior(.appPreferredWithInAppBrowserFallback)
    }

    func requestLogin(
        from viewController: UIViewController,
        completion: @escaping (Result<TCGBProviderAuthToken, TCGBAuthNaverFailure>) -> Void
    ) {
        NidOAuth.shared.requestLogin(from: viewController) { result in
            switch result {
            case .success(let loginResult):
                let authToken = TCGBProviderAuthToken(
                    accessToken: loginResult.accessToken.tokenString,
                    accessTokenSecret: nil,
                    refreshToken: loginResult.refreshToken.tokenString,
                    expirationTime: Int(loginResult.accessToken.expiresAt.timeIntervalSince1970)
                )
                completion(.success(authToken))
            case .failure(let error):
                completion(.failure(Self.failure(from: error)))
            }
        }
    }

    func handleURL(_ url: URL) -> Bool {
        return NidOAuth.shared.handleURL(url)
    }

    func logout() {
        NidOAuth.shared.logout()
    }

    func disconnect(completion: @escaping (TCGBAuthNaverFailure?) -> Void) {
        NidOAuth.shared.disconnect { result in
            switch result {
            case .success:
                completion(nil)
            case .failure(let error):
                completion(Self.failure(from: error))
            }
        }
    }
}

extension TCGBAuthNaverSDKConnection {
    static func failure(from error: NidError) -> TCGBAuthNaverFailure {
        switch error {
        case .clientError(.canceledByUser):
            return .webCanceled
        case let .serverError(.authError(errorCode, errorDescription)):
            return .authError(errorCode: errorCode, errorDescription: errorDescription, sdkError: error)
        case .clientError(let detail):
            return .other(kind: "clientError.\(Self.kindName(of: detail))", sdkError: error)
        case .serverError(let detail):
            return .other(kind: "serverError.\(Self.kindName(of: detail))", sdkError: error)
        @unknown default:
            return .other(kind: "unknown", sdkError: error)
        }
    }

    private static func kindName(of detail: NidError.ClientErrorDetail) -> String {
        switch detail {
        case .initalizeNotCalled:
            return "initalizeNotCalled"
        case .multipleInitalizationAttempt:
            return "multipleInitalizationAttempt"
        case .missingClientConfiguration:
            return "missingClientConfiguration"
        case .invalidClientConfigurationFormat:
            return "invalidClientConfigurationFormat"
        case .canceledByUser:
            return "canceledByUser"
        case .unsupportedResponseType:
            return "unsupportedResponseType"
        case .naverAppNotInstalled:
            return "naverAppNotInstalled"
        case .presentationAnchorNotFound:
            return "presentationAnchorNotFound"
        @unknown default:
            return "unknown"
        }
    }

    private static func kindName(of detail: NidError.ServerErrorDetail) -> String {
        switch detail {
        case .invalidState:
            return "invalidState"
        case .invalidURLResponse:
            return "invalidURLResponse"
        case .invalidResponseFormat:
            return "invalidResponseFormat"
        case .networkError:
            return "networkError"
        case .webAuthenticationInternalError:
            return "webAuthenticationInternalError"
        case .authError:
            return "authError"
        @unknown default:
            return "unknown"
        }
    }
}
