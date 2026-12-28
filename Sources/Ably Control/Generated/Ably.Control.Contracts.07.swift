public import Ably_Control_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AblyControlContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(appId: String) async throws(Ably.Control.Failure) -> [Ably.Control.RuleResponse]
            func create(appId: String, _ request: Ably.Control.RulePost) async throws(Ably.Control.Failure) -> Ably.Control.RuleResponse
            func get(appId: String, ruleId: String) async throws(Ably.Control.Failure) -> Ably.Control.RuleResponse
            func update(appId: String, ruleId: String, _ request: Ably.Control.RulePatch) async throws(Ably.Control.Failure) -> Ably.Control.RuleResponse
            func delete(appId: String, ruleId: String) async throws(Ably.Control.Failure)
        }
    }
}

extension AblyControlContracts.API.Apps.Rules: HTTP.Interface {}

extension AblyControlContracts.API.Apps.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apps"
        \.appId
        "rules"
    }
}

extension AblyControlContracts.API.Apps.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps"
        \.appId
        "rules"
        HTTP.Body.json(Ably.Control.RulePost.self)
    }
}

extension AblyControlContracts.API.Apps.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apps"
        \.appId
        "rules"
        \.ruleId
    }
}

extension AblyControlContracts.API.Apps.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/apps"
        \.appId
        "rules"
        \.ruleId
        HTTP.Body.json(Ably.Control.RulePatch.self)
    }
}

extension AblyControlContracts.API.Apps.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/apps"
        \.appId
        "rules"
        \.ruleId
    }
}
