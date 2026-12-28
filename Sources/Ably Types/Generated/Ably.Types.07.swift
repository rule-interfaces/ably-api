import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var text: String
        @Named("clientId")
        public var clientId: String?
        public var headers: JSON?
        public var metadata: JSON?
        @Named("userClaim")
        public var userClaim: String?
        @Named("roomId")
        public var roomId: String?
        public var serial: String?
        public var timestamp: Int64?
        public var action: Ably.Message.Action?
        public var version: Ably.Message.Version?
        public var reactions: Ably.MessageReactions?

        public init(
            text: String,
            clientId: String? = nil,
            headers: JSON? = nil,
            metadata: JSON? = nil,
            userClaim: String? = nil,
            roomId: String? = nil,
            serial: String? = nil,
            timestamp: Int64? = nil,
            action: Ably.Message.Action? = nil,
            version: Ably.Message.Version? = nil,
            reactions: Ably.MessageReactions? = nil
        ) {
            self.text = text
            self.clientId = clientId
            self.headers = headers
            self.metadata = metadata
            self.userClaim = userClaim
            self.roomId = roomId
            self.serial = serial
            self.timestamp = timestamp
            self.action = action
            self.version = version
            self.reactions = reactions
        }
    }
}

extension Ably.Message.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "message.create": .messageCreate
            case "message.update": .messageUpdate
            case "message.delete": .messageDelete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .messageCreate: "message.create"
        case .messageUpdate: "message.update"
        case .messageDelete: "message.delete"
        case .other(let value): value
        }
    }
}

extension Ably.Message {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case messageCreate
        case messageUpdate
        case messageDelete
        case other(String)
    }
}

extension Ably.Message {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        public var serial: String?
        public var timestamp: Int64?
        @Named("clientId")
        public var clientId: String?
        public var description: String?
        public var metadata: JSON?

        public init(serial: String? = nil, timestamp: Int64? = nil, clientId: String? = nil, description: String? = nil, metadata: JSON? = nil) {
            self.serial = serial
            self.timestamp = timestamp
            self.clientId = clientId
            self.description = description
            self.metadata = metadata
        }
    }
}
