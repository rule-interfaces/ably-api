public import Ably_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AblyContracts.API.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Object: Object.Interface, Sendable {
        public protocol Interface {
            func get(channelId: String, _ query: AblyContracts.API.Channels.Object.Request.GetChannelIdQuery) async throws(Ably.Failure) -> AblyContracts.API.Channels.Object.Reply.GetChannelIdQuery
            func publish(channelId: String, _ request: Ably.OperationRequest) async throws(Ably.Failure) -> Ably.PublishResponse
            func get(
                channelId: String,
                objectId: String,
                _ query: AblyContracts.API.Channels.Object.Request.GetChannelIdObjectIdQuery
            ) async throws(Ably.Failure) -> AblyContracts.API.Channels.Object.Reply.GetChannelIdObjectId
        }
    }
}

extension AblyContracts.API.Channels.Object: HTTP.Interface {}

extension AblyContracts.API.Channels.Object.GetChannelIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "channels"
        \.channelId
        "object"
        HTTP.Query.form(AblyContracts.API.Channels.Object.Request.GetChannelIdQuery.self)
    }
}

extension AblyContracts.API.Channels.Object.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "channels"
        \.channelId
        "object"
        HTTP.Body.json(Ably.OperationRequest.self)
    }
}

extension AblyContracts.API.Channels.Object.GetChannelIdObjectId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "channels"
        \.channelId
        "object"
        \.objectId
        HTTP.Query.form(AblyContracts.API.Channels.Object.Request.GetChannelIdObjectIdQuery.self)
    }
}

extension AblyContracts.API.Channels.Object {
    public enum Request {}
}

extension AblyContracts.API.Channels.Object.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetChannelIdQuery: Hashable, Sendable, Form.Coded {
        public var compact: Bool?
        public var path: String?

        public init(compact: Bool? = nil, path: String? = nil) {
            self.compact = compact
            self.path = path
        }
    }
}

extension AblyContracts.API.Channels.Object.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetChannelIdObjectIdQuery: Hashable, Sendable, Form.Coded {
        public var compact: Bool?
        public var path: String?

        public init(compact: Bool? = nil, path: String? = nil) {
            self.compact = compact
            self.path = path
        }
    }
}

extension AblyContracts.API.Channels.Object {
    public enum Reply {}
}

extension AblyContracts.API.Channels.Object.Reply {
    public enum GetChannelIdQuery: Hashable, Sendable, JSON.Coded {
        indirect case liveMapObjectV2(Ably.LiveMapObjectV2)
        indirect case liveCounterObjectV2(Ably.LiveCounterObjectV2)
        indirect case number(Double)
        indirect case liveMapCompact([String: AblyContracts.API.Channels.Object.Reply.GetChannelIdQuery.LiveMapCompact])
        case other(JSON)
    }
}

extension AblyContracts.API.Channels.Object.Reply {
    public enum GetChannelIdObjectId: Hashable, Sendable, JSON.Coded {
        indirect case liveMapObjectV2(Ably.LiveMapObjectV2)
        indirect case liveCounterObjectV2(Ably.LiveCounterObjectV2)
        indirect case number(Double)
        indirect case liveMapCompact([String: AblyContracts.API.Channels.Object.Reply.GetChannelIdObjectId.LiveMapCompact])
        case other(JSON)
    }
}

extension AblyContracts.API.Channels.Object.Reply.GetChannelIdQuery.LiveMapCompact {
    public static var coder: Ably.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Ably.has(json, ["objectId"]) { return .objectIdValue(try Ably.ObjectIdValue.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .liveMapCompact(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .objectIdValue(let value): try Ably.ObjectIdValue.coder.json(value)
                case .liveMapCompact(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension AblyContracts.API.Channels.Object.Reply.GetChannelIdQuery {
    public static var coder: Ably.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Ably.has(json, ["objectId", "map"]) { return .liveMapObjectV2(try Ably.LiveMapObjectV2.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["objectId", "counter"]) { return .liveCounterObjectV2(try Ably.LiveCounterObjectV2.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .liveMapCompact(try JSON.Dictionary(AblyContracts.API.Channels.Object.Reply.GetChannelIdQuery.LiveMapCompact.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .liveMapObjectV2(let value): try Ably.LiveMapObjectV2.coder.json(value)
                case .liveCounterObjectV2(let value): try Ably.LiveCounterObjectV2.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .liveMapCompact(let value): try JSON.Dictionary(AblyContracts.API.Channels.Object.Reply.GetChannelIdQuery.LiveMapCompact.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension AblyContracts.API.Channels.Object.Reply.GetChannelIdQuery {
    public enum LiveMapCompact: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case objectIdValue(Ably.ObjectIdValue)
        indirect case liveMapCompact(JSON)
        case other(JSON)
    }
}

extension AblyContracts.API.Channels.Object.Reply.GetChannelIdObjectId.LiveMapCompact {
    public static var coder: Ably.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Ably.has(json, ["objectId"]) { return .objectIdValue(try Ably.ObjectIdValue.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .liveMapCompact(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .objectIdValue(let value): try Ably.ObjectIdValue.coder.json(value)
                case .liveMapCompact(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension AblyContracts.API.Channels.Object.Reply.GetChannelIdObjectId {
    public static var coder: Ably.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Ably.has(json, ["objectId", "map"]) { return .liveMapObjectV2(try Ably.LiveMapObjectV2.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["objectId", "counter"]) { return .liveCounterObjectV2(try Ably.LiveCounterObjectV2.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .liveMapCompact(try JSON.Dictionary(AblyContracts.API.Channels.Object.Reply.GetChannelIdObjectId.LiveMapCompact.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .liveMapObjectV2(let value): try Ably.LiveMapObjectV2.coder.json(value)
                case .liveCounterObjectV2(let value): try Ably.LiveCounterObjectV2.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .liveMapCompact(let value): try JSON.Dictionary(AblyContracts.API.Channels.Object.Reply.GetChannelIdObjectId.LiveMapCompact.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension AblyContracts.API.Channels.Object.Reply.GetChannelIdObjectId {
    public enum LiveMapCompact: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case objectIdValue(Ably.ObjectIdValue)
        indirect case liveMapCompact(JSON)
        case other(JSON)
    }
}
