import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmqpExternalRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AmqpExternalRulePatch.RuleType
        public var status: String?
        @Named("requestMode")
        public var requestMode: String?
        public var source: Ably.Control.RuleSourcePatch?
        public var target: Ably.Control.AmqpExternalRulePatch.Target?

        public init(status: String? = nil, requestMode: String? = nil, source: Ably.Control.RuleSourcePatch? = nil, target: Ably.Control.AmqpExternalRulePatch.Target? = nil) {
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .amqpExternal
        }

        private init(
            ruleType: Ably.Control.AmqpExternalRulePatch.RuleType,
            status: String?,
            requestMode: String?,
            source: Ably.Control.RuleSourcePatch?,
            target: Ably.Control.AmqpExternalRulePatch.Target?
        ) {
            self.ruleType = ruleType
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.AmqpExternalRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AmqpExternalRulePatch.Target {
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

extension Ably.Control.AmqpExternalRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amqpExternal = "amqp/external"
    }
}

extension Ably.Control.AmqpExternalRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String?
        @Named("routingKey")
        public var routingKey: String?
        @Named("mandatoryRoute")
        public var mandatoryRoute: Bool?
        @Named("persistentMessages")
        public var persistentMessages: Bool?
        @Named("messageTtl")
        public var messageTtl: Int64?
        public var headers: [Ably.Control.AmqpExternalRulePatch.Target.Headers]?
        public var enveloped: Bool?
        public var format: String?

        public init(
            url: String? = nil,
            routingKey: String? = nil,
            mandatoryRoute: Bool? = nil,
            persistentMessages: Bool? = nil,
            messageTtl: Int64? = nil,
            headers: [Ably.Control.AmqpExternalRulePatch.Target.Headers]? = nil,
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
