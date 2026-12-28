import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmqpRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AmqpRulePatch.RuleType
        public var status: String?
        @Named("requestMode")
        public var requestMode: String?
        public var source: Ably.Control.RuleSourcePatch?
        public var target: Ably.Control.AmqpRulePatch.Target?

        public init(status: String? = nil, requestMode: String? = nil, source: Ably.Control.RuleSourcePatch? = nil, target: Ably.Control.AmqpRulePatch.Target? = nil) {
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .amqp
        }

        private init(ruleType: Ably.Control.AmqpRulePatch.RuleType, status: String?, requestMode: String?, source: Ably.Control.RuleSourcePatch?, target: Ably.Control.AmqpRulePatch.Target?) {
            self.ruleType = ruleType
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.AmqpRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AmqpRulePatch.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}

extension Ably.Control.AmqpRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amqp
    }
}

extension Ably.Control.AmqpRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("queueId")
        public var queueId: String?
        public var headers: [Ably.Control.AmqpRulePatch.Target.Headers]?
        public var enveloped: Bool?
        public var format: String?

        public init(queueId: String? = nil, headers: [Ably.Control.AmqpRulePatch.Target.Headers]? = nil, enveloped: Bool? = nil, format: String? = nil) {
            self.queueId = queueId
            self.headers = headers
            self.enveloped = enveloped
            self.format = format
        }
    }
}
