import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishAwsLambdaRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.BeforePublishAwsLambdaRulePost.RuleType
        @Named("beforePublishConfig")
        public var beforePublishConfig: Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig
        @Named("invocationMode")
        public let invocationMode: Ably.Control.BeforePublishAwsLambdaRulePost.InvocationMode
        public var target: Ably.Control.BeforePublishAwsLambdaRulePost.Target
        public var status: String?
        @Named("chatRoomFilter")
        public var chatRoomFilter: String?
        public var source: Ably.Control.RuleSource?

        public init(
            beforePublishConfig: Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig,
            target: Ably.Control.BeforePublishAwsLambdaRulePost.Target,
            status: String? = nil,
            chatRoomFilter: String? = nil,
            source: Ably.Control.RuleSource? = nil
        ) {
            self.beforePublishConfig = beforePublishConfig
            self.target = target
            self.status = status
            self.chatRoomFilter = chatRoomFilter
            self.source = source
            self.ruleType = .awsLambdaBeforePublish
            self.invocationMode = .beforePublish
        }

        private init(
            ruleType: Ably.Control.BeforePublishAwsLambdaRulePost.RuleType,
            beforePublishConfig: Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig,
            invocationMode: Ably.Control.BeforePublishAwsLambdaRulePost.InvocationMode,
            target: Ably.Control.BeforePublishAwsLambdaRulePost.Target,
            status: String?,
            chatRoomFilter: String?,
            source: Ably.Control.RuleSource?
        ) {
            self.ruleType = ruleType
            self.beforePublishConfig = beforePublishConfig
            self.invocationMode = invocationMode
            self.target = target
            self.status = status
            self.chatRoomFilter = chatRoomFilter
            self.source = source
        }
    }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig.FailedAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REJECT": .reject
            case "PUBLISH": .publish
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reject: "REJECT"
        case .publish: "PUBLISH"
        case .other(let value): value
        }
    }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig.TooManyRequestsAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RETRY": .retry
            case "FAIL": .fail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .retry: "RETRY"
        case .fail: "FAIL"
        case .other(let value): value
        }
    }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig {
    public enum FailedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case publish
        case other(String)
    }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig {
    public enum TooManyRequestsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retry
        case fail
        case other(String)
    }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost.Target.Authentication {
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

extension Ably.Control.BeforePublishAwsLambdaRulePost.Target {
    public enum Authentication: Hashable, Sendable, JSON.Coded {
        indirect case awsAccessKeys(Ably.Control.AwsAccessKeys)
        indirect case awsAssumeRole(Ably.Control.AwsAssumeRole)
        case other(JSON)
    }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsLambdaBeforePublish = "aws/lambda/before-publish"
    }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishConfig: Hashable, Sendable, JSON.Coded {
        @Named("retryTimeout")
        public var retryTimeout: Int64
        @Named("maxRetries")
        public var maxRetries: Int64
        @Named("failedAction")
        public var failedAction: Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig.FailedAction
        @Named("tooManyRequestsAction")
        public var tooManyRequestsAction: Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig.TooManyRequestsAction

        public init(
            retryTimeout: Int64,
            maxRetries: Int64,
            failedAction: Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig.FailedAction,
            tooManyRequestsAction: Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig.TooManyRequestsAction
        ) {
            self.retryTimeout = retryTimeout
            self.maxRetries = maxRetries
            self.failedAction = failedAction
            self.tooManyRequestsAction = tooManyRequestsAction
        }
    }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case beforePublish = "BEFORE_PUBLISH"
    }
}

extension Ably.Control.BeforePublishAwsLambdaRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var region: String
        @Named("functionName")
        public var functionName: String
        public var authentication: Ably.Control.BeforePublishAwsLambdaRulePost.Target.Authentication

        public init(region: String, functionName: String, authentication: Ably.Control.BeforePublishAwsLambdaRulePost.Target.Authentication) {
            self.region = region
            self.functionName = functionName
            self.authentication = authentication
        }
    }
}
