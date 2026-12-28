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
    public struct Queues: Queues.Interface, Sendable {
        public protocol Interface {
            func list(appId: String) async throws(Ably.Control.Failure) -> [Ably.Control.QueueResponse]
            func create(appId: String, _ request: AblyControlContracts.API.Apps.Queues.Request.Create) async throws(Ably.Control.Failure) -> Ably.Control.QueueResponse
            func delete(appId: String, queueId: String) async throws(Ably.Control.Failure)
        }
    }
}

extension AblyControlContracts.API.Apps.Queues: HTTP.Interface {}

extension AblyControlContracts.API.Apps.Queues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apps"
        \.appId
        "queues"
    }
}

extension AblyControlContracts.API.Apps.Queues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps"
        \.appId
        "queues"
        HTTP.Body.json(AblyControlContracts.API.Apps.Queues.Request.Create.self)
    }
}

extension AblyControlContracts.API.Apps.Queues.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/apps"
        \.appId
        "queues"
        \.queueId
    }
}

extension AblyControlContracts.API.Apps.Queues {
    public enum Request {}
}

extension AblyControlContracts.API.Apps.Queues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var ttl: Int64
        @Named("maxLength")
        public var maxLength: Int64
        public var region: String

        public init(name: String, ttl: Int64, maxLength: Int64, region: String) {
            self.name = name
            self.ttl = ttl
            self.maxLength = maxLength
            self.region = region
        }
    }
}
