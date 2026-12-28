public import Ably_Control_Types

extension Ably.Control.Path.App {
    public struct Keys: Sendable {
        package let contract: AblyControlContracts.API
        package let appId: String
    }
}

extension Ably.Control.Path.App {
    public var keys: Ably.Control.Path.App.Keys { .init(contract: contract, appId: appId) }
}

extension Ably.Control.Path.App.Keys {
    public func list() async throws(Ably.Control.Failure) -> [Ably.Control.KeyResponse] { try await self.contract.apps.keys.list(appId: self.appId) }

    public func create(name: String, capability: [String: [String]], revocableTokens: Bool? = nil) async throws(Ably.Control.Failure) -> Ably.Control.KeyResponse {
        try await self.contract.apps.keys.create(appId: self.appId, AblyControlContracts.API.Apps.Keys.Request.Create(name: name, capability: capability, revocableTokens: revocableTokens))
    }
}
