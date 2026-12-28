import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("appId")
        public var appId: String?
        public var name: String?
        public var region: String?
        public var amqp: Ably.Control.QueueResponse.Amqp?
        public var stomp: Ably.Control.QueueResponse.Stomp?
        public var state: String?
        public var messages: Ably.Control.QueueResponse.Messages?
        public var stats: Ably.Control.QueueResponse.Stats?
        public var ttl: Int64?
        @Named("maxLength")
        public var maxLength: Int64?
        public var deadletter: Bool?
        @Named("deadletterId")
        public var deadletterId: String?

        public init(
            id: String? = nil,
            appId: String? = nil,
            name: String? = nil,
            region: String? = nil,
            amqp: Ably.Control.QueueResponse.Amqp? = nil,
            stomp: Ably.Control.QueueResponse.Stomp? = nil,
            state: String? = nil,
            messages: Ably.Control.QueueResponse.Messages? = nil,
            stats: Ably.Control.QueueResponse.Stats? = nil,
            ttl: Int64? = nil,
            maxLength: Int64? = nil,
            deadletter: Bool? = nil,
            deadletterId: String? = nil
        ) {
            self.id = id
            self.appId = appId
            self.name = name
            self.region = region
            self.amqp = amqp
            self.stomp = stomp
            self.state = state
            self.messages = messages
            self.stats = stats
            self.ttl = ttl
            self.maxLength = maxLength
            self.deadletter = deadletter
            self.deadletterId = deadletterId
        }
    }
}

extension Ably.Control.QueueResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amqp: Hashable, Sendable, JSON.Coded {
        public var uri: String?
        @Named("queueName")
        public var queueName: String?

        public init(uri: String? = nil, queueName: String? = nil) {
            self.uri = uri
            self.queueName = queueName
        }
    }
}

extension Ably.Control.QueueResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stomp: Hashable, Sendable, JSON.Coded {
        public var uri: String?
        public var host: String?
        public var destination: String?

        public init(uri: String? = nil, host: String? = nil, destination: String? = nil) {
            self.uri = uri
            self.host = host
            self.destination = destination
        }
    }
}

extension Ably.Control.QueueResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var ready: Int64?
        public var unacknowledged: Int64?
        public var total: Int64?

        public init(ready: Int64? = nil, unacknowledged: Int64? = nil, total: Int64? = nil) {
            self.ready = ready
            self.unacknowledged = unacknowledged
            self.total = total
        }
    }
}

extension Ably.Control.QueueResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        @Named("publishRate")
        public var publishRate: Double?
        @Named("deliveryRate")
        public var deliveryRate: Double?
        @Named("acknowledgementRate")
        public var acknowledgementRate: Double?

        public init(publishRate: Double? = nil, deliveryRate: Double? = nil, acknowledgementRate: Double? = nil) {
            self.publishRate = publishRate
            self.deliveryRate = deliveryRate
            self.acknowledgementRate = acknowledgementRate
        }
    }
}
