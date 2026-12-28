import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PulsarRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.PulsarRulePost.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.PulsarRulePost.Target
        public var status: String?

        public init(requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.PulsarRulePost.Target, status: String? = nil) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
            self.ruleType = .pulsar
        }

        private init(ruleType: Ably.Control.PulsarRulePost.RuleType, requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.PulsarRulePost.Target, status: String?) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
        }
    }
}

extension Ably.Control.PulsarRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.PulsarRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pulsar
    }
}

extension Ably.Control.PulsarRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("serviceUrl")
        public var serviceUrl: String
        public var authentication: Ably.Control.PulsarTokenAuth
        @Named("routingKey")
        public var routingKey: String?
        @Named("tlsTrustCerts")
        public var tlsTrustCerts: [String]?
        public var enveloped: Bool?
        public var format: String?

        public init(
            topic: String,
            serviceUrl: String,
            authentication: Ably.Control.PulsarTokenAuth,
            routingKey: String? = nil,
            tlsTrustCerts: [String]? = nil,
            enveloped: Bool? = nil,
            format: String? = nil
        ) {
            self.topic = topic
            self.serviceUrl = serviceUrl
            self.authentication = authentication
            self.routingKey = routingKey
            self.tlsTrustCerts = tlsTrustCerts
            self.enveloped = enveloped
            self.format = format
        }
    }
}
