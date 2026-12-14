import Foundation

#if canImport(Prelude)
// Swift Package Manager: apple-sdk is its own `Prelude` module. Under
// CocoaPods it is vendored into this pod, so its types are in scope.
import Prelude
#endif

/// Native `Prelude` clients keyed by SDK key, for the
/// `dispatchSignals` and `verifySilent` method-channel calls.
///
/// Each client declares silent verification as implemented, so
/// Prelude may answer a verification created with this device's
/// Dispatch ID with `method: "silent"`.
final class PreludeSdkClients: @unchecked Sendable {
    private var clients: [String: Prelude] = [:]
    private let queue = DispatchQueue(label: "so.prelude.flutterauthsdk.sdk-clients")

    func client(for sdkKey: String) -> Prelude {
        queue.sync {
            if let existing = clients[sdkKey] {
                return existing
            }
            let created = Prelude(
                Configuration(sdkKey: sdkKey, implementedFeatures: [.silentVerification])
            )
            clients[sdkKey] = created
            return created
        }
    }

    func dispatchSignals(sdkKey: String) async throws -> String {
        try await client(for: sdkKey).dispatchSignals()
    }

    func verifySilent(sdkKey: String, url: URL, timeout: TimeInterval) async throws -> String {
        try await client(for: sdkKey).verifySilent(url: url, timeout: timeout)
    }
}
