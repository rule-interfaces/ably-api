public import Ably_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AblyContracts.API.Chat.Rooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Occupancy: Occupancy.Interface, Sendable {
        public protocol Interface {
            func get(
                version: String,
                roomName: String,
                _ query: AblyContracts.API.Chat.Rooms.Occupancy.Request.GetQuery,
                _ headers: AblyContracts.API.Chat.Rooms.Occupancy.Request.GetHeaders
            ) async throws(Ably.Failure) -> AblyContracts.API.Chat.Rooms.Occupancy.Reply.Get
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Occupancy: HTTP.Interface {}

extension AblyContracts.API.Chat.Rooms.Occupancy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "chat"
        \.version
        "rooms"
        \.roomName
        "occupancy"
        HTTP.Query.form(AblyContracts.API.Chat.Rooms.Occupancy.Request.GetQuery.self)
        HTTP.Header.record(AblyContracts.API.Chat.Rooms.Occupancy.Request.GetHeaders.self)
    }
}

extension AblyContracts.API.Chat.Rooms.Occupancy {
    public enum Request {}
}

extension AblyContracts.API.Chat.Rooms.Occupancy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("clientId")
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Occupancy.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Occupancy {
    public enum Reply {}
}

extension AblyContracts.API.Chat.Rooms.Occupancy.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var connections: Int64?
        @Named("presenceMembers")
        public var presenceMembers: Int64?

        public init(connections: Int64? = nil, presenceMembers: Int64? = nil) {
            self.connections = connections
            self.presenceMembers = presenceMembers
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Occupancy.Request.GetHeaders {
    public static var names: [String] { ["X-Ably-ClientId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAblyClientId: values.xAblyClientId)
    }

    public var values: Values { .init(xAblyClientId: xAblyClientId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AblyContracts.API.Chat.Rooms.Occupancy.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Ably-ClientId")
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}
