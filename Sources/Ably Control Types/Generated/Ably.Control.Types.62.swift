import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsLambdaRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AwsLambdaRulePatch.RuleType
        public var status: String?
        @Named("requestMode")
        public var requestMode: String?
        public var source: Ably.Control.RuleSourcePatch?
        public var target: Ably.Control.AwsLambdaRulePatch.Target?

        public init(status: String? = nil, requestMode: String? = nil, source: Ably.Control.RuleSourcePatch? = nil, target: Ably.Control.AwsLambdaRulePatch.Target? = nil) {
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .awsLambda
        }

        private init(
            ruleType: Ably.Control.AwsLambdaRulePatch.RuleType,
            status: String?,
            requestMode: String?,
            source: Ably.Control.RuleSourcePatch?,
            target: Ably.Control.AwsLambdaRulePatch.Target?
        ) {
            self.ruleType = ruleType
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.AwsLambdaRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AwsLambdaRulePatch.Target.Authentication {
    public static var coder: Ably.Control.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["authenticationMode"] == .string("credentials") { return .awsAccessKeys(try Ably.Control.AwsAccessKeys.coder.parse(json: json)) }
                if json.isObject && json["authenticationMode"] == .string("assumeRole") { return .awsAssumeRole(try Ably.Control.AwsAssumeRole.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsAccessKeys(let value): try Ably.Control.AwsAccessKeys.coder.json(value)
                case .awsAssumeRole(let value): try Ably.Control.AwsAssumeRole.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Ably.Control.AwsLambdaRulePatch.Target {
    public enum Authentication: Hashable, Sendable, JSON.Coded {
        indirect case awsAccessKeys(Ably.Control.AwsAccessKeys)
        indirect case awsAssumeRole(Ably.Control.AwsAssumeRole)
        case other(JSON)
    }
}

extension Ably.Control.AwsLambdaRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsLambda = "aws/lambda"
    }
}

extension Ably.Control.AwsLambdaRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var region: String
        @Named("functionName")
        public var functionName: String
        public var authentication: Ably.Control.AwsLambdaRulePatch.Target.Authentication
        public var enveloped: Bool?

        public init(region: String, functionName: String, authentication: Ably.Control.AwsLambdaRulePatch.Target.Authentication, enveloped: Bool? = nil) {
            self.region = region
            self.functionName = functionName
            self.authentication = authentication
            self.enveloped = enveloped
        }
    }
}
