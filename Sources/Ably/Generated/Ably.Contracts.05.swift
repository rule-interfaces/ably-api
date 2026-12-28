public import Ably_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AblyContracts.API.Chat.Rooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var reactions: AblyContracts.API.Chat.Rooms.Messages.Reactions { get }
            var clientReactions: AblyContracts.API.Chat.Rooms.Messages.ClientReactions { get }
            func list(
                version: String,
                roomName: String,
                _ query: AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery,
                _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.ListHeaders
            ) async throws(Ably.Failure) -> HTTP.Reply.Message<AblyContracts.API.Chat.Rooms.Messages.Reply.ListHeaders, [Ably.Message]>
            func create(
                version: String,
                roomName: String,
                _ query: AblyContracts.API.Chat.Rooms.Messages.Request.CreateQuery,
                _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.CreateHeaders,
                _ request: AblyContracts.API.Chat.Rooms.Messages.Request.Create
            ) async throws(Ably.Failure) -> Ably.Message
            func get(
                version: String,
                roomName: String,
                serial: String,
                _ query: AblyContracts.API.Chat.Rooms.Messages.Request.GetQuery,
                _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.GetHeaders
            ) async throws(Ably.Failure) -> Ably.Message
            func replace(
                version: String,
                roomName: String,
                serial: String,
                _ query: AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceQuery,
                _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceHeaders,
                _ request: AblyContracts.API.Chat.Rooms.Messages.Request.Replace
            ) async throws(Ably.Failure) -> Ably.Message
            func delete(
                version: String,
                roomName: String,
                serial: String,
                _ query: AblyContracts.API.Chat.Rooms.Messages.Request.DeleteQuery,
                _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.DeleteHeaders,
                _ request: AblyContracts.API.Chat.Rooms.Messages.Request.Delete
            ) async throws(Ably.Failure) -> Ably.Message
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages: HTTP.Interface {}

extension AblyContracts.API.Chat.Rooms.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "chat"
        \.version
        "rooms"
        \.roomName
        "messages"
        HTTP.Query.form(AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery.self)
        HTTP.Header.record(AblyContracts.API.Chat.Rooms.Messages.Request.ListHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AblyContracts.API.Chat.Rooms.Messages.Reply.ListHeaders>, HTTP.Reply.JSON<[Ably.Message].Codec>>,
            Ably.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AblyContracts.API.Chat.Rooms.Messages.Reply.ListHeaders.self), HTTP.Reply.JSON([Ably.Message].coder)), or: Ably.Failure.refusal)
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chat"
        \.version
        "rooms"
        \.roomName
        "messages"
        HTTP.Query.form(AblyContracts.API.Chat.Rooms.Messages.Request.CreateQuery.self)
        HTTP.Header.record(AblyContracts.API.Chat.Rooms.Messages.Request.CreateHeaders.self)
        HTTP.Body.json(AblyContracts.API.Chat.Rooms.Messages.Request.Create.self)
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "chat"
        \.version
        "rooms"
        \.roomName
        "messages"
        \.serial
        HTTP.Query.form(AblyContracts.API.Chat.Rooms.Messages.Request.GetQuery.self)
        HTTP.Header.record(AblyContracts.API.Chat.Rooms.Messages.Request.GetHeaders.self)
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "chat"
        \.version
        "rooms"
        \.roomName
        "messages"
        \.serial
        HTTP.Query.form(AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceQuery.self)
        HTTP.Header.record(AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceHeaders.self)
        HTTP.Body.json(AblyContracts.API.Chat.Rooms.Messages.Request.Replace.self)
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chat"
        \.version
        "rooms"
        \.roomName
        "messages"
        \.serial
        "delete"
        HTTP.Query.form(AblyContracts.API.Chat.Rooms.Messages.Request.DeleteQuery.self)
        HTTP.Header.record(AblyContracts.API.Chat.Rooms.Messages.Request.DeleteHeaders.self)
        HTTP.Body.json(AblyContracts.API.Chat.Rooms.Messages.Request.Delete.self)
    }
}

extension AblyContracts.API.Chat.Rooms.Messages {
    public enum Request {}
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("fromSerial")
        public var fromSerial: String?
        @Named("orderBy")
        public var orderBy: AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery.OrderBy?
        @Named("clientId")
        public var clientId: String?

        public init(limit: Int64? = nil, fromSerial: String? = nil, orderBy: AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery.OrderBy? = nil, clientId: String? = nil) {
            self.limit = limit
            self.fromSerial = fromSerial
            self.orderBy = orderBy
            self.clientId = clientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("clientId")
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var headers: JSON?
        public var metadata: JSON?

        public init(text: String, headers: JSON? = nil, metadata: JSON? = nil) {
            self.text = text
            self.headers = headers
            self.metadata = metadata
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("clientId")
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("clientId")
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: AblyContracts.API.Chat.Rooms.Messages.Request.Replace.Message?
        public var description: String?
        public var metadata: JSON?

        public init(message: AblyContracts.API.Chat.Rooms.Messages.Request.Replace.Message? = nil, description: String? = nil, metadata: JSON? = nil) {
            self.message = message
            self.description = description
            self.metadata = metadata
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("clientId")
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: JSON?

        public init(description: String? = nil, metadata: JSON? = nil) {
            self.description = description
            self.metadata = metadata
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages {
    public enum Reply {}
}

extension AblyContracts.API.Chat.Rooms.Messages.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oldestFirst
        case newestFirst
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.ListHeaders {
    public static var names: [String] { ["X-Ably-ClientId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAblyClientId: values.xAblyClientId)
    }

    public var values: Values { .init(xAblyClientId: xAblyClientId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Ably-ClientId")
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reply.ListHeaders {
    public static var names: [String] { ["Link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.CreateHeaders {
    public static var names: [String] { ["X-Ably-ClientId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAblyClientId: values.xAblyClientId)
    }

    public var values: Values { .init(xAblyClientId: xAblyClientId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Ably-ClientId")
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.GetHeaders {
    public static var names: [String] { ["X-Ably-ClientId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAblyClientId: values.xAblyClientId)
    }

    public var values: Values { .init(xAblyClientId: xAblyClientId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Ably-ClientId")
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceHeaders {
    public static var names: [String] { ["X-Ably-ClientId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAblyClientId: values.xAblyClientId)
    }

    public var values: Values { .init(xAblyClientId: xAblyClientId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Ably-ClientId")
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var headers: JSON?
        public var metadata: JSON?

        public init(text: String, headers: JSON? = nil, metadata: JSON? = nil) {
            self.text = text
            self.headers = headers
            self.metadata = metadata
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.DeleteHeaders {
    public static var names: [String] { ["X-Ably-ClientId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAblyClientId: values.xAblyClientId)
    }

    public var values: Values { .init(xAblyClientId: xAblyClientId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AblyContracts.API.Chat.Rooms.Messages.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Ably-ClientId")
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}
