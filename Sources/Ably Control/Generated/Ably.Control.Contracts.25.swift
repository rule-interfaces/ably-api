public import Ably_Control_Types

extension Ably.Control.Path.App {
    public struct Key: Sendable {
        package let contract: AblyControlContracts.API
        package let appId: String
        package let keyId: String
    }
}

extension Ably.Control.Path.App {
    public func key(_ keyId: String) -> Ably.Control.Path.App.Key { .init(contract: contract, appId: appId, keyId: keyId) }
}

extension Ably.Control.Path.App.Key {
    public func update(name: String? = nil, revocableTokens: Bool? = nil, capability: [String: [String]]? = nil) async throws(Ably.Control.Failure) -> Ably.Control.KeyResponse {
        try await self.contract.apps.keys.update(
            appId: self.appId,
            keyId: self.keyId,
            AblyControlContracts.API.Apps.Keys.Request.Update(name: name, revocableTokens: revocableTokens, capability: capability)
        )
    }

    public func revoke() async throws(Ably.Control.Failure) { try await self.contract.apps.keys.revoke(appId: self.appId, keyId: self.keyId) }
}
