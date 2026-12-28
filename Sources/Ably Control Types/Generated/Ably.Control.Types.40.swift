import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsLambdaRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AwsLambdaRulePost.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.AwsLambdaRulePost.Target
        public var status: String?

        public init(requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.AwsLambdaRulePost.Target, status: String? = nil) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
            self.ruleType = .awsLambda
        }

        private init(ruleType: Ably.Control.AwsLambdaRulePost.RuleType, requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.AwsLambdaRulePost.Target, status: String?) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
        }
    }
}

extension Ably.Control.AwsLambdaRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AwsLambdaRulePost.Target.Authentication {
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

extension Ably.Control.AwsLambdaRulePost.Target {
    public enum Authentication: Hashable, Sendable, JSON.Coded {
        indirect case awsAccessKeys(Ably.Control.AwsAccessKeys)
        indirect case awsAssumeRole(Ably.Control.AwsAssumeRole)
        case other(JSON)
    }
}

extension Ably.Control.AwsLambdaRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsLambda = "aws/lambda"
    }
}

extension Ably.Control.AwsLambdaRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var region: String
        @Named("functionName")
        public var functionName: String
        public var authentication: Ably.Control.AwsLambdaRulePost.Target.Authentication
        public var enveloped: Bool?

        public init(region: String, functionName: String, authentication: Ably.Control.AwsLambdaRulePost.Target.Authentication, enveloped: Bool? = nil) {
            self.region = region
            self.functionName = functionName
            self.authentication = authentication
            self.enveloped = enveloped
        }
    }
}
