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
import JSON

extension AblyContracts.API.Chat.Rooms.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientReactions: ClientReactions.Interface, Sendable {
        public protocol Interface {
            func get(
                version: String,
                roomName: String,
                serial: String,
                _ query: AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetQuery,
                _ headers: AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetHeaders
            ) async throws(Ably.Failure) -> Ably.MessageReactions
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.ClientReactions: HTTP.Interface {}

extension AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "chat"
        \.version
        "rooms"
        \.roomName
        "messages"
        \.serial
        "client-reactions"
        HTTP.Query.form(AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetQuery.self)
        HTTP.Header.record(AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetHeaders.self)
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.ClientReactions {
    public enum Request {}
}

extension AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("forClientId")
        public var forClientId: String?
        @Named("clientId")
        public var clientId: String?

        public init(forClientId: String? = nil, clientId: String? = nil) {
            self.forClientId = forClientId
            self.clientId = clientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetHeaders {
    public static var names: [String] { ["X-Ably-ClientId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAblyClientId: values.xAblyClientId)
    }

    public var values: Values { .init(xAblyClientId: xAblyClientId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Ably-ClientId")
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}
