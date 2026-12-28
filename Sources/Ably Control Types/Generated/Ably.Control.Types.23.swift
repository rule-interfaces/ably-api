import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmqpExternalRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AmqpExternalRuleResponse.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.AmqpExternalRuleResponse.Target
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
            target: Ably.Control.AmqpExternalRuleResponse.Target,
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
            self.ruleType = .amqpExternal
        }

        private init(
            ruleType: Ably.Control.AmqpExternalRuleResponse.RuleType,
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.AmqpExternalRuleResponse.Target,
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

extension Ably.Control.AmqpExternalRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AmqpExternalRuleResponse.Target {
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

extension Ably.Control.AmqpExternalRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amqpExternal = "amqp/external"
    }
}

extension Ably.Control.AmqpExternalRuleResponse {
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
        public var headers: [Ably.Control.AmqpExternalRuleResponse.Target.Headers]?
        public var enveloped: Bool?
        public var format: String?

        public init(
            url: String,
            routingKey: String,
            mandatoryRoute: Bool,
            persistentMessages: Bool,
            messageTtl: Int64? = nil,
            headers: [Ably.Control.AmqpExternalRuleResponse.Target.Headers]? = nil,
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
