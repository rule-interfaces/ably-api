import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KafkaRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.KafkaRulePatch.RuleType
        public var status: String?
        @Named("requestMode")
        public var requestMode: String?
        public var source: Ably.Control.RuleSourcePatch?
        public var target: Ably.Control.KafkaRulePatch.Target?

        public init(status: String? = nil, requestMode: String? = nil, source: Ably.Control.RuleSourcePatch? = nil, target: Ably.Control.KafkaRulePatch.Target? = nil) {
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .kafka
        }

        private init(ruleType: Ably.Control.KafkaRulePatch.RuleType, status: String?, requestMode: String?, source: Ably.Control.RuleSourcePatch?, target: Ably.Control.KafkaRulePatch.Target?) {
            self.ruleType = ruleType
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.KafkaRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.KafkaRulePatch.Target.Auth.Sasl.Mechanism {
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

extension Ably.Control.KafkaRulePatch.Target.Auth.Sasl {
    public enum Mechanism: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plain
        case scramSha256
        case scramSha512
        case other(String)
    }
}

extension Ably.Control.KafkaRulePatch.Target.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sasl: Hashable, Sendable, JSON.Coded {
        public var mechanism: Ably.Control.KafkaRulePatch.Target.Auth.Sasl.Mechanism?
        public var username: String?
        public var password: String?

        public init(mechanism: Ably.Control.KafkaRulePatch.Target.Auth.Sasl.Mechanism? = nil, username: String? = nil, password: String? = nil) {
            self.mechanism = mechanism
            self.username = username
            self.password = password
        }
    }
}

extension Ably.Control.KafkaRulePatch.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Auth: Hashable, Sendable, JSON.Coded {
        public var sasl: Ably.Control.KafkaRulePatch.Target.Auth.Sasl?

        public init(sasl: Ably.Control.KafkaRulePatch.Target.Auth.Sasl? = nil) {
            self.sasl = sasl
        }
    }
}

extension Ably.Control.KafkaRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kafka
    }
}

extension Ably.Control.KafkaRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("routingKey")
        public var routingKey: String?
        public var brokers: [String]?
        public var auth: Ably.Control.KafkaRulePatch.Target.Auth?
        public var enveloped: Bool?
        public var format: String?

        public init(routingKey: String? = nil, brokers: [String]? = nil, auth: Ably.Control.KafkaRulePatch.Target.Auth? = nil, enveloped: Bool? = nil, format: String? = nil) {
            self.routingKey = routingKey
            self.brokers = brokers
            self.auth = auth
            self.enveloped = enveloped
            self.format = format
        }
    }
}
