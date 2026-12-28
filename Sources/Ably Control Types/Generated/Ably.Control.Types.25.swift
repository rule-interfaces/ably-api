import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PulsarRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.PulsarRuleResponse.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.PulsarRuleResponse.Target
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
            target: Ably.Control.PulsarRuleResponse.Target,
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
            self.ruleType = .pulsar
        }

        private init(
            ruleType: Ably.Control.PulsarRuleResponse.RuleType,
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.PulsarRuleResponse.Target,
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

extension Ably.Control.PulsarRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.PulsarRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pulsar
    }
}

extension Ably.Control.PulsarRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("routingKey")
        public var routingKey: String?
        public var topic: String?
        @Named("serviceUrl")
        public var serviceUrl: String?
        @Named("tlsTrustCerts")
        public var tlsTrustCerts: [String]?
        public var authentication: Ably.Control.PulsarTokenAuth?
        public var enveloped: Bool?
        public var format: String?

        public init(
            routingKey: String? = nil,
            topic: String? = nil,
            serviceUrl: String? = nil,
            tlsTrustCerts: [String]? = nil,
            authentication: Ably.Control.PulsarTokenAuth? = nil,
            enveloped: Bool? = nil,
            format: String? = nil
        ) {
            self.routingKey = routingKey
            self.topic = topic
            self.serviceUrl = serviceUrl
            self.tlsTrustCerts = tlsTrustCerts
            self.authentication = authentication
            self.enveloped = enveloped
            self.format = format
        }
    }
}
