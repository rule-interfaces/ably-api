import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareWorkerRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.CloudflareWorkerRuleResponse.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.CloudflareWorkerRuleResponse.Target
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
            target: Ably.Control.CloudflareWorkerRuleResponse.Target,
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
            self.ruleType = .httpCloudflareWorker
        }

        private init(
            ruleType: Ably.Control.CloudflareWorkerRuleResponse.RuleType,
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.CloudflareWorkerRuleResponse.Target,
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

extension Ably.Control.CloudflareWorkerRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.CloudflareWorkerRuleResponse.Target {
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

extension Ably.Control.CloudflareWorkerRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpCloudflareWorker = "http/cloudflare-worker"
    }
}

extension Ably.Control.CloudflareWorkerRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var headers: [Ably.Control.CloudflareWorkerRuleResponse.Target.Headers]?
        @Named("signingKeyId")
        public var signingKeyId: String?

        public init(url: String, headers: [Ably.Control.CloudflareWorkerRuleResponse.Target.Headers]? = nil, signingKeyId: String? = nil) {
            self.url = url
            self.headers = headers
            self.signingKeyId = signingKeyId
        }
    }
}
