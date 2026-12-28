import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareWorkerRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.CloudflareWorkerRulePost.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.CloudflareWorkerRulePost.Target
        public var status: String?

        public init(requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.CloudflareWorkerRulePost.Target, status: String? = nil) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
            self.ruleType = .httpCloudflareWorker
        }

        private init(
            ruleType: Ably.Control.CloudflareWorkerRulePost.RuleType,
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.CloudflareWorkerRulePost.Target,
            status: String?
        ) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
        }
    }
}

extension Ably.Control.CloudflareWorkerRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.CloudflareWorkerRulePost.Target {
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

extension Ably.Control.CloudflareWorkerRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpCloudflareWorker = "http/cloudflare-worker"
    }
}

extension Ably.Control.CloudflareWorkerRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var headers: [Ably.Control.CloudflareWorkerRulePost.Target.Headers]?
        @Named("signingKeyId")
        public var signingKeyId: String?

        public init(url: String, headers: [Ably.Control.CloudflareWorkerRulePost.Target.Headers]? = nil, signingKeyId: String? = nil) {
            self.url = url
            self.headers = headers
            self.signingKeyId = signingKeyId
        }
    }
}
