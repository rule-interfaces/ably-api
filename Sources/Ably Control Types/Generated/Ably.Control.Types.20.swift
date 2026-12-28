import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishAwsLambdaRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.BeforePublishAwsLambdaRuleResponse.RuleType
        @Named("invocationMode")
        public let invocationMode: Ably.Control.BeforePublishAwsLambdaRuleResponse.InvocationMode
        @Named("beforePublishConfig")
        public var beforePublishConfig: Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig
        public var target: Ably.Control.BeforePublishAwsLambdaRuleResponse.Target
        public var id: String?
        @Named("appId")
        public var appId: String?
        public var version: String?
        public var status: String?
        public var created: Int64?
        public var modified: Int64?
        @Named("_links")
        public var links: JSON?
        public var source: Ably.Control.RuleSource?
        @Named("chatRoomFilter")
        public var chatRoomFilter: String?

        public init(
            beforePublishConfig: Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig,
            target: Ably.Control.BeforePublishAwsLambdaRuleResponse.Target,
            id: String? = nil,
            appId: String? = nil,
            version: String? = nil,
            status: String? = nil,
            created: Int64? = nil,
            modified: Int64? = nil,
            links: JSON? = nil,
            source: Ably.Control.RuleSource? = nil,
            chatRoomFilter: String? = nil
        ) {
            self.beforePublishConfig = beforePublishConfig
            self.target = target
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.links = links
            self.source = source
            self.chatRoomFilter = chatRoomFilter
            self.ruleType = .awsLambdaBeforePublish
            self.invocationMode = .beforePublish
        }

        private init(
            ruleType: Ably.Control.BeforePublishAwsLambdaRuleResponse.RuleType,
            invocationMode: Ably.Control.BeforePublishAwsLambdaRuleResponse.InvocationMode,
            beforePublishConfig: Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig,
            target: Ably.Control.BeforePublishAwsLambdaRuleResponse.Target,
            id: String?,
            appId: String?,
            version: String?,
            status: String?,
            created: Int64?,
            modified: Int64?,
            links: JSON?,
            source: Ably.Control.RuleSource?,
            chatRoomFilter: String?
        ) {
            self.ruleType = ruleType
            self.invocationMode = invocationMode
            self.beforePublishConfig = beforePublishConfig
            self.target = target
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.links = links
            self.source = source
            self.chatRoomFilter = chatRoomFilter
        }
    }
}

extension Ably.Control.BeforePublishAwsLambdaRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.BeforePublishAwsLambdaRuleResponse.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig.FailedAction {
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

extension Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig.TooManyRequestsAction {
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

extension Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig {
    public enum FailedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case publish
        case other(String)
    }
}

extension Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig {
    public enum TooManyRequestsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retry
        case fail
        case other(String)
    }
}

extension Ably.Control.BeforePublishAwsLambdaRuleResponse.Target.Authentication {
    public static var coder: Ably.Control.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["authenticationMode"] == .string("assumeRole") { return .awsAssumeRole(try Ably.Control.AwsAssumeRole.coder.parse(json: json)) }
                if json.isObject && json["authenticationMode"] == .string("credentials") { return .awsAccessKeysResponse(try Ably.Control.AwsAccessKeysResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsAccessKeysResponse(let value): try Ably.Control.AwsAccessKeysResponse.coder.json(value)
                case .awsAssumeRole(let value): try Ably.Control.AwsAssumeRole.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Ably.Control.BeforePublishAwsLambdaRuleResponse.Target {
    public enum Authentication: Hashable, Sendable, JSON.Coded {
        indirect case awsAccessKeysResponse(Ably.Control.AwsAccessKeysResponse)
        indirect case awsAssumeRole(Ably.Control.AwsAssumeRole)
        case other(JSON)
    }
}

extension Ably.Control.BeforePublishAwsLambdaRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsLambdaBeforePublish = "aws/lambda/before-publish"
    }
}

extension Ably.Control.BeforePublishAwsLambdaRuleResponse {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case beforePublish = "BEFORE_PUBLISH"
    }
}

extension Ably.Control.BeforePublishAwsLambdaRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishConfig: Hashable, Sendable, JSON.Coded {
        @Named("retryTimeout")
        public var retryTimeout: Int64
        @Named("maxRetries")
        public var maxRetries: Int64
        @Named("failedAction")
        public var failedAction: Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig.FailedAction
        @Named("tooManyRequestsAction")
        public var tooManyRequestsAction: Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig.TooManyRequestsAction

        public init(
            retryTimeout: Int64,
            maxRetries: Int64,
            failedAction: Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig.FailedAction,
            tooManyRequestsAction: Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig.TooManyRequestsAction
        ) {
            self.retryTimeout = retryTimeout
            self.maxRetries = maxRetries
            self.failedAction = failedAction
            self.tooManyRequestsAction = tooManyRequestsAction
        }
    }
}

extension Ably.Control.BeforePublishAwsLambdaRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var region: String
        @Named("functionName")
        public var functionName: String
        public var authentication: Ably.Control.BeforePublishAwsLambdaRuleResponse.Target.Authentication

        public init(region: String, functionName: String, authentication: Ably.Control.BeforePublishAwsLambdaRuleResponse.Target.Authentication) {
            self.region = region
            self.functionName = functionName
            self.authentication = authentication
        }
    }
}
