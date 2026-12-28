import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudFunctionRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.GoogleCloudFunctionRulePatch.RuleType
        public var status: String?
        @Named("requestMode")
        public var requestMode: String?
        public var source: Ably.Control.RuleSourcePatch?
        public var target: Ably.Control.GoogleCloudFunctionRulePatch.Target?

        public init(status: String? = nil, requestMode: String? = nil, source: Ably.Control.RuleSourcePatch? = nil, target: Ably.Control.GoogleCloudFunctionRulePatch.Target? = nil) {
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .httpGoogleCloudFunction
        }

        private init(
            ruleType: Ably.Control.GoogleCloudFunctionRulePatch.RuleType,
            status: String?,
            requestMode: String?,
            source: Ably.Control.RuleSourcePatch?,
            target: Ably.Control.GoogleCloudFunctionRulePatch.Target?
        ) {
            self.ruleType = ruleType
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.GoogleCloudFunctionRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.GoogleCloudFunctionRulePatch.Target {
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

extension Ably.Control.GoogleCloudFunctionRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpGoogleCloudFunction = "http/google-cloud-function"
    }
}

extension Ably.Control.GoogleCloudFunctionRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var region: String?
        @Named("projectId")
        public var projectId: String?
        @Named("functionName")
        public var functionName: String?
        public var headers: [Ably.Control.GoogleCloudFunctionRulePatch.Target.Headers]?
        @Named("signingKeyId")
        public var signingKeyId: String?
        public var enveloped: Bool?
        public var format: String?

        public init(
            region: String? = nil,
            projectId: String? = nil,
            functionName: String? = nil,
            headers: [Ably.Control.GoogleCloudFunctionRulePatch.Target.Headers]? = nil,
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
