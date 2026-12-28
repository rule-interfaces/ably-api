public import Ably_Control_Types

extension Ably.Control.Path.App {
    public struct Rule: Sendable {
        package let contract: AblyControlContracts.API
        package let appId: String
        package let ruleId: String
    }
}

extension Ably.Control.Path.App {
    public func rule(_ ruleId: String) -> Ably.Control.Path.App.Rule { .init(contract: contract, appId: appId, ruleId: ruleId) }
}

extension Ably.Control.Path.App.Rule {
    public func get() async throws(Ably.Control.Failure) -> Ably.Control.RuleResponse { try await self.contract.apps.rules.get(appId: self.appId, ruleId: self.ruleId) }

    public func update(_ request: Ably.Control.RulePatch) async throws(Ably.Control.Failure) -> Ably.Control.RuleResponse {
        try await self.contract.apps.rules.update(appId: self.appId, ruleId: self.ruleId, request)
    }

    public func delete() async throws(Ably.Control.Failure) { try await self.contract.apps.rules.delete(appId: self.appId, ruleId: self.ruleId) }
}
