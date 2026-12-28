import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsSqsRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AwsSqsRulePost.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.AwsSqsRulePost.Target
        public var status: String?

        public init(requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.AwsSqsRulePost.Target, status: String? = nil) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
            self.ruleType = .awsSqs
        }

        private init(ruleType: Ably.Control.AwsSqsRulePost.RuleType, requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.AwsSqsRulePost.Target, status: String?) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
        }
    }
}

extension Ably.Control.AwsSqsRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AwsSqsRulePost.Target.Authentication {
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

extension Ably.Control.AwsSqsRulePost.Target {
    public enum Authentication: Hashable, Sendable, JSON.Coded {
        indirect case awsAccessKeys(Ably.Control.AwsAccessKeys)
        indirect case awsAssumeRole(Ably.Control.AwsAssumeRole)
        case other(JSON)
    }
}

extension Ably.Control.AwsSqsRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsSqs = "aws/sqs"
    }
}

extension Ably.Control.AwsSqsRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var region: String
        @Named("awsAccountId")
        public var awsAccountId: String
        @Named("queueName")
        public var queueName: String
        public var authentication: Ably.Control.AwsSqsRulePost.Target.Authentication
        public var enveloped: Bool?
        public var format: String?

        public init(region: String, awsAccountId: String, queueName: String, authentication: Ably.Control.AwsSqsRulePost.Target.Authentication, enveloped: Bool? = nil, format: String? = nil) {
            self.region = region
            self.awsAccountId = awsAccountId
            self.queueName = queueName
            self.authentication = authentication
            self.enveloped = enveloped
            self.format = format
        }
    }
}
