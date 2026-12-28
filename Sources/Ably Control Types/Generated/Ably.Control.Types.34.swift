import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.HttpRulePost.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.HttpRulePost.Target
        public var status: String?

        public init(requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.HttpRulePost.Target, status: String? = nil) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
            self.ruleType = .http
        }

        private init(ruleType: Ably.Control.HttpRulePost.RuleType, requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.HttpRulePost.Target, status: String?) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
        }
    }
}

extension Ably.Control.HttpRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.HttpRulePost.Target {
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

extension Ably.Control.HttpRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension Ably.Control.HttpRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var format: String
        public var headers: [Ably.Control.HttpRulePost.Target.Headers]?
        @Named("signingKeyId")
        public var signingKeyId: String?
        public var enveloped: Bool?

        public init(url: String, format: String, headers: [Ably.Control.HttpRulePost.Target.Headers]? = nil, signingKeyId: String? = nil, enveloped: Bool? = nil) {
            self.url = url
            self.format = format
            self.headers = headers
            self.signingKeyId = signingKeyId
            self.enveloped = enveloped
        }
    }
}
