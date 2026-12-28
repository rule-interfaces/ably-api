import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KafkaRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.KafkaRuleResponse.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.KafkaRuleResponse.Target
        public var id: String?
        @Named("appId")
        public var appId: String?
        public var version: String?
        public var status: String?
        public var created: Int64?
        public var modified: Int64?
        @Named("_links")
        public var links: JSON?

        public init(
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.KafkaRuleResponse.Target,
            id: String? = nil,
            appId: String? = nil,
            version: String? = nil,
            status: String? = nil,
            created: Int64? = nil,
            modified: Int64? = nil,
            links: JSON? = nil
        ) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.links = links
            self.ruleType = .kafka
        }

        private init(
            ruleType: Ably.Control.KafkaRuleResponse.RuleType,
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.KafkaRuleResponse.Target,
            id: String?,
            appId: String?,
            version: String?,
            status: String?,
            created: Int64?,
            modified: Int64?,
            links: JSON?
        ) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.links = links
        }
    }
}

extension Ably.Control.KafkaRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.KafkaRuleResponse.Target.Auth.Sasl.Mechanism {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plain": .plain
            case "scram-sha-256": .scramSha256
            case "scram-sha-512": .scramSha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plain: "plain"
        case .scramSha256: "scram-sha-256"
        case .scramSha512: "scram-sha-512"
        case .other(let value): value
        }
    }
}

extension Ably.Control.KafkaRuleResponse.Target.Auth.Sasl {
    public enum Mechanism: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plain
        case scramSha256
        case scramSha512
        case other(String)
    }
}

extension Ably.Control.KafkaRuleResponse.Target.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sasl: Hashable, Sendable, JSON.Coded {
        public var mechanism: Ably.Control.KafkaRuleResponse.Target.Auth.Sasl.Mechanism?
        public var username: String?
        public var password: String?

        public init(mechanism: Ably.Control.KafkaRuleResponse.Target.Auth.Sasl.Mechanism? = nil, username: String? = nil, password: String? = nil) {
            self.mechanism = mechanism
            self.username = username
            self.password = password
        }
    }
}

extension Ably.Control.KafkaRuleResponse.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Auth: Hashable, Sendable, JSON.Coded {
        public var sasl: Ably.Control.KafkaRuleResponse.Target.Auth.Sasl?

        public init(sasl: Ably.Control.KafkaRuleResponse.Target.Auth.Sasl? = nil) {
            self.sasl = sasl
        }
    }
}

extension Ably.Control.KafkaRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kafka
    }
}

extension Ably.Control.KafkaRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("routingKey")
        public var routingKey: String
        public var brokers: [String]
        public var auth: Ably.Control.KafkaRuleResponse.Target.Auth
        public var enveloped: Bool?
        public var format: String?

        public init(routingKey: String, brokers: [String], auth: Ably.Control.KafkaRuleResponse.Target.Auth, enveloped: Bool? = nil, format: String? = nil) {
            self.routingKey = routingKey
            self.brokers = brokers
            self.auth = auth
            self.enveloped = enveloped
            self.format = format
        }
    }
}
