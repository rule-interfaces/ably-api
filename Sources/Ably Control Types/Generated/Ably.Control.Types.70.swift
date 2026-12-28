import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PulsarRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.PulsarRulePatch.RuleType
        public var status: String?
        @Named("requestMode")
        public var requestMode: String?
        public var source: Ably.Control.RuleSourcePatch?
        public var target: Ably.Control.PulsarRulePatch.Target?

        public init(status: String? = nil, requestMode: String? = nil, source: Ably.Control.RuleSourcePatch? = nil, target: Ably.Control.PulsarRulePatch.Target? = nil) {
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .pulsar
        }

        private init(ruleType: Ably.Control.PulsarRulePatch.RuleType, status: String?, requestMode: String?, source: Ably.Control.RuleSourcePatch?, target: Ably.Control.PulsarRulePatch.Target?) {
            self.ruleType = ruleType
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.PulsarRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.PulsarRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pulsar
    }
}

extension Ably.Control.PulsarRulePatch {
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
