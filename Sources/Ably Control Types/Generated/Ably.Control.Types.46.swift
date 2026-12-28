import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmqpExternalRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AmqpExternalRulePost.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.AmqpExternalRulePost.Target

        public init(requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.AmqpExternalRulePost.Target) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .amqpExternal
        }

        private init(ruleType: Ably.Control.AmqpExternalRulePost.RuleType, requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.AmqpExternalRulePost.Target) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.AmqpExternalRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AmqpExternalRulePost.Target {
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

extension Ably.Control.AmqpExternalRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amqpExternal = "amqp/external"
    }
}

extension Ably.Control.AmqpExternalRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("routingKey")
        public var routingKey: String
        @Named("mandatoryRoute")
        public var mandatoryRoute: Bool
        @Named("persistentMessages")
        public var persistentMessages: Bool
        @Named("messageTtl")
        public var messageTtl: Int64?
        public var headers: [Ably.Control.AmqpExternalRulePost.Target.Headers]?
        public var enveloped: Bool?
        public var format: String?

        public init(
            url: String,
            routingKey: String,
            mandatoryRoute: Bool,
            persistentMessages: Bool,
            messageTtl: Int64? = nil,
            headers: [Ably.Control.AmqpExternalRulePost.Target.Headers]? = nil,
            enveloped: Bool? = nil,
            format: String? = nil
        ) {
            self.url = url
            self.routingKey = routingKey
            self.mandatoryRoute = mandatoryRoute
            self.persistentMessages = persistentMessages
            self.messageTtl = messageTtl
            self.headers = headers
            self.enveloped = enveloped
            self.format = format
        }
    }
}
