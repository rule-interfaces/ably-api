import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureFunctionRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AzureFunctionRuleResponse.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.AzureFunctionRuleResponse.Target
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
            target: Ably.Control.AzureFunctionRuleResponse.Target,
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
            self.ruleType = .httpAzureFunction
        }

        private init(
            ruleType: Ably.Control.AzureFunctionRuleResponse.RuleType,
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.AzureFunctionRuleResponse.Target,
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

extension Ably.Control.AzureFunctionRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AzureFunctionRuleResponse.Target {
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

extension Ably.Control.AzureFunctionRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpAzureFunction = "http/azure-function"
    }
}

extension Ably.Control.AzureFunctionRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("azureAppId")
        public var azureAppId: String
        @Named("azureFunctionName")
        public var azureFunctionName: String
        public var headers: [Ably.Control.AzureFunctionRuleResponse.Target.Headers]?
        @Named("signingKeyId")
        public var signingKeyId: String?
        public var enveloped: Bool?
        public var format: String?

        public init(
            azureAppId: String,
            azureFunctionName: String,
            headers: [Ably.Control.AzureFunctionRuleResponse.Target.Headers]? = nil,
            signingKeyId: String? = nil,
            enveloped: Bool? = nil,
            format: String? = nil
        ) {
            self.azureAppId = azureAppId
            self.azureFunctionName = azureFunctionName
            self.headers = headers
            self.signingKeyId = signingKeyId
            self.enveloped = enveloped
            self.format = format
        }
    }
}
