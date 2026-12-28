import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudFunctionRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.GoogleCloudFunctionRuleResponse.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.GoogleCloudFunctionRuleResponse.Target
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
            target: Ably.Control.GoogleCloudFunctionRuleResponse.Target,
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
            self.ruleType = .httpGoogleCloudFunction
        }

        private init(
            ruleType: Ably.Control.GoogleCloudFunctionRuleResponse.RuleType,
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.GoogleCloudFunctionRuleResponse.Target,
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

extension Ably.Control.GoogleCloudFunctionRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.GoogleCloudFunctionRuleResponse.Target {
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

extension Ably.Control.GoogleCloudFunctionRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpGoogleCloudFunction = "http/google-cloud-function"
    }
}

extension Ably.Control.GoogleCloudFunctionRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var region: String
        @Named("projectId")
        public var projectId: String
        @Named("functionName")
        public var functionName: String
        public var headers: [Ably.Control.GoogleCloudFunctionRuleResponse.Target.Headers]?
        @Named("signingKeyId")
        public var signingKeyId: String?
        public var enveloped: Bool?
        public var format: String?

        public init(
            region: String,
            projectId: String,
            functionName: String,
            headers: [Ably.Control.GoogleCloudFunctionRuleResponse.Target.Headers]? = nil,
            signingKeyId: String? = nil,
            enveloped: Bool? = nil,
            format: String? = nil
        ) {
            self.region = region
            self.projectId = projectId
            self.functionName = functionName
            self.headers = headers
            self.signingKeyId = signingKeyId
            self.enveloped = enveloped
            self.format = format
        }
    }
}
