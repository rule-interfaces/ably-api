import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudFunctionRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.GoogleCloudFunctionRulePost.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.GoogleCloudFunctionRulePost.Target

        public init(requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.GoogleCloudFunctionRulePost.Target) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .httpGoogleCloudFunction
        }

        private init(ruleType: Ably.Control.GoogleCloudFunctionRulePost.RuleType, requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.GoogleCloudFunctionRulePost.Target) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.GoogleCloudFunctionRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.GoogleCloudFunctionRulePost.Target {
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

extension Ably.Control.GoogleCloudFunctionRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpGoogleCloudFunction = "http/google-cloud-function"
    }
}

extension Ably.Control.GoogleCloudFunctionRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var region: String
        @Named("projectId")
        public var projectId: String
        @Named("functionName")
        public var functionName: String
        public var headers: [Ably.Control.GoogleCloudFunctionRulePost.Target.Headers]?
        @Named("signingKeyId")
        public var signingKeyId: String?
        public var enveloped: Bool?
        public var format: String?

        public init(
            region: String,
            projectId: String,
            functionName: String,
            headers: [Ably.Control.GoogleCloudFunctionRulePost.Target.Headers]? = nil,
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
