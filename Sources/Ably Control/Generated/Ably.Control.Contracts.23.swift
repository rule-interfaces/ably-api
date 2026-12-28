public import Ably_Control_Types

extension Ably.Control.Path.App {
    public struct Rules: Sendable {
        package let contract: AblyControlContracts.API
        package let appId: String
    }
}

extension Ably.Control.Path.App {
    public var rules: Ably.Control.Path.App.Rules { .init(contract: contract, appId: appId) }
}

extension Ably.Control.Path.App.Rules {
    public func list() async throws(Ably.Control.Failure) -> [Ably.Control.RuleResponse] { try await self.contract.apps.rules.list(appId: self.appId) }

    public func create(_ request: Ably.Control.RulePost) async throws(Ably.Control.Failure) -> Ably.Control.RuleResponse { try await self.contract.apps.rules.create(appId: self.appId, request) }
}
