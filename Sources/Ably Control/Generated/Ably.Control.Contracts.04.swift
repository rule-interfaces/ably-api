public import Ably_Control_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AblyControlContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list(appId: String) async throws(Ably.Control.Failure) -> [Ably.Control.KeyResponse]
            func create(appId: String, _ request: AblyControlContracts.API.Apps.Keys.Request.Create) async throws(Ably.Control.Failure) -> Ably.Control.KeyResponse
            func update(appId: String, keyId: String, _ request: AblyControlContracts.API.Apps.Keys.Request.Update) async throws(Ably.Control.Failure) -> Ably.Control.KeyResponse
            func revoke(appId: String, keyId: String) async throws(Ably.Control.Failure)
        }
    }
}

extension AblyControlContracts.API.Apps.Keys: HTTP.Interface {}

extension AblyControlContracts.API.Apps.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apps"
        \.appId
        "keys"
    }
}

extension AblyControlContracts.API.Apps.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps"
        \.appId
        "keys"
        HTTP.Body.json(AblyControlContracts.API.Apps.Keys.Request.Create.self)
    }
}

extension AblyControlContracts.API.Apps.Keys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/apps"
        \.appId
        "keys"
        \.keyId
        HTTP.Body.json(AblyControlContracts.API.Apps.Keys.Request.Update.self)
    }
}

extension AblyControlContracts.API.Apps.Keys.Revoke: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps"
        \.appId
        "keys"
        \.keyId
        "revoke"
    }
}

extension AblyControlContracts.API.Apps.Keys {
    public enum Request {}
}

extension AblyControlContracts.API.Apps.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var capability: [String: [String]]
        @Named("revocableTokens")
        public var revocableTokens: Bool?

        public init(name: String, capability: [String: [String]], revocableTokens: Bool? = nil) {
            self.name = name
            self.capability = capability
            self.revocableTokens = revocableTokens
        }
    }
}

extension AblyControlContracts.API.Apps.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("revocableTokens")
        public var revocableTokens: Bool?
        public var capability: [String: [String]]?

        public init(name: String? = nil, revocableTokens: Bool? = nil, capability: [String: [String]]? = nil) {
            self.name = name
            self.revocableTokens = revocableTokens
            self.capability = capability
        }
    }
}
