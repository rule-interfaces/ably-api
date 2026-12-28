import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareWorkerRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.CloudflareWorkerRulePatch.RuleType
        public var status: String?
        @Named("requestMode")
        public var requestMode: String?
        public var source: Ably.Control.RuleSourcePatch?
        public var target: Ably.Control.CloudflareWorkerRulePatch.Target?

        public init(status: String? = nil, requestMode: String? = nil, source: Ably.Control.RuleSourcePatch? = nil, target: Ably.Control.CloudflareWorkerRulePatch.Target? = nil) {
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .httpCloudflareWorker
        }

        private init(
            ruleType: Ably.Control.CloudflareWorkerRulePatch.RuleType,
            status: String?,
            requestMode: String?,
            source: Ably.Control.RuleSourcePatch?,
            target: Ably.Control.CloudflareWorkerRulePatch.Target?
        ) {
            self.ruleType = ruleType
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.CloudflareWorkerRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.CloudflareWorkerRulePatch.Target {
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

extension Ably.Control.CloudflareWorkerRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpCloudflareWorker = "http/cloudflare-worker"
    }
}

extension Ably.Control.CloudflareWorkerRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var headers: [Ably.Control.CloudflareWorkerRulePatch.Target.Headers]?
        @Named("signingKeyId")
        public var signingKeyId: String?

        public init(url: String? = nil, headers: [Ably.Control.CloudflareWorkerRulePatch.Target.Headers]? = nil, signingKeyId: String? = nil) {
            self.url = url
            self.headers = headers
            self.signingKeyId = signingKeyId
        }
    }
}
