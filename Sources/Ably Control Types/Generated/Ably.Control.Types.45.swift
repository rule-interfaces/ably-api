import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmqpRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AmqpRulePost.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.AmqpRulePost.Target
        public var status: String?

        public init(requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.AmqpRulePost.Target, status: String? = nil) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
            self.ruleType = .amqp
        }

        private init(ruleType: Ably.Control.AmqpRulePost.RuleType, requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.AmqpRulePost.Target, status: String?) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
        }
    }
}

extension Ably.Control.AmqpRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AmqpRulePost.Target {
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

extension Ably.Control.AmqpRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amqp
    }
}

extension Ably.Control.AmqpRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("queueId")
        public var queueId: String
        public var headers: [Ably.Control.AmqpRulePost.Target.Headers]?
        public var enveloped: Bool?
        public var format: String?

        public init(queueId: String, headers: [Ably.Control.AmqpRulePost.Target.Headers]? = nil, enveloped: Bool? = nil, format: String? = nil) {
            self.queueId = queueId
            self.headers = headers
            self.enveloped = enveloped
            self.format = format
        }
    }
}
