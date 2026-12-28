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

extension AblyContracts.API.Chat.Rooms.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reactions: Reactions.Interface, Sendable {
        public protocol Interface {
            func create(
                version: String,
                roomName: String,
                serial: String,
                _ query: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateQuery,
                _ headers: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateHeaders,
                _ request: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create
            ) async throws(Ably.Failure) -> AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply.Create
            func delete(
                version: String,
                roomName: String,
                serial: String,
                _ query: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery,
                _ headers: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteHeaders
            ) async throws(Ably.Failure) -> AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply.Delete
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions: HTTP.Interface {}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chat"
        \.version
        "rooms"
        \.roomName
        "messages"
        \.serial
        "reactions"
        HTTP.Query.form(AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateQuery.self)
        HTTP.Header.record(AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateHeaders.self)
        HTTP.Body.json(AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create.self)
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "chat"
        \.version
        "rooms"
        \.roomName
        "messages"
        \.serial
        "reactions"
        HTTP.Query.form(AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery.self)
        HTTP.Header.record(AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteHeaders.self)
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions {
    public enum Request {}
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("clientId")
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create.TypeValue
        public var name: String
        public var count: Int64?

        public init(type: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create.TypeValue, name: String, count: Int64? = nil) {
            self.type = type
            self.name = name
            self.count = count
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var type: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery.TypeValue
        public var name: String
        @Named("clientId")
        public var clientId: String?

        public init(type: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery.TypeValue, name: String, clientId: String? = nil) {
            self.type = type
            self.name = name
            self.clientId = clientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions {
    public enum Reply {}
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var serial: String?

        public init(serial: String? = nil) {
            self.serial = serial
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var serial: String?

        public init(serial: String? = nil) {
            self.serial = serial
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateHeaders {
    public static var names: [String] { ["X-Ably-ClientId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAblyClientId: values.xAblyClientId)
    }

    public var values: Values { .init(xAblyClientId: xAblyClientId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Ably-ClientId")
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unique": .unique
            case "distinct": .distinct
            case "multiple": .multiple
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unique: "unique"
        case .distinct: "distinct"
        case .multiple: "multiple"
        case .other(let value): value
        }
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unique
        case distinct
        case multiple
        case other(String)
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery.TypeValue {
    public var description: String { rawValue }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unique
        case distinct
        case multiple
    }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteHeaders {
    public static var names: [String] { ["X-Ably-ClientId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAblyClientId: values.xAblyClientId)
    }

    public var values: Values { .init(xAblyClientId: xAblyClientId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Ably-ClientId")
        public var xAblyClientId: String?

        public init(xAblyClientId: String? = nil) {
            self.xAblyClientId = xAblyClientId
        }
    }
}
