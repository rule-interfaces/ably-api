import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureFunctionRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AzureFunctionRulePatch.RuleType
        public var status: String?
        @Named("requestMode")
        public var requestMode: String?
        public var source: Ably.Control.RuleSourcePatch?
        public var target: Ably.Control.AzureFunctionRulePatch.Target?

        public init(status: String? = nil, requestMode: String? = nil, source: Ably.Control.RuleSourcePatch? = nil, target: Ably.Control.AzureFunctionRulePatch.Target? = nil) {
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .httpAzureFunction
        }

        private init(
            ruleType: Ably.Control.AzureFunctionRulePatch.RuleType,
            status: String?,
            requestMode: String?,
            source: Ably.Control.RuleSourcePatch?,
            target: Ably.Control.AzureFunctionRulePatch.Target?
        ) {
            self.ruleType = ruleType
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.AzureFunctionRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AzureFunctionRulePatch.Target {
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

extension Ably.Control.AzureFunctionRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpAzureFunction = "http/azure-function"
    }
}

extension Ably.Control.AzureFunctionRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("azureAppId")
        public var azureAppId: String?
        @Named("azureFunctionName")
        public var azureFunctionName: String?
        public var headers: [Ably.Control.AzureFunctionRulePatch.Target.Headers]?
        @Named("signingKeyId")
        public var signingKeyId: String?
        public var enveloped: Bool?
        public var format: String?

        public init(
            azureAppId: String? = nil,
            azureFunctionName: String? = nil,
            headers: [Ably.Control.AzureFunctionRulePatch.Target.Headers]? = nil,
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
