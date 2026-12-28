import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureTextModerationRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AzureTextModerationRulePost.RuleType
        @Named("beforePublishConfig")
        public var beforePublishConfig: Ably.Control.AzureTextModerationRulePost.BeforePublishConfig
        @Named("invocationMode")
        public let invocationMode: Ably.Control.AzureTextModerationRulePost.InvocationMode
        public var target: Ably.Control.AzureTextModerationRulePost.Target
        public var status: String?
        @Named("chatRoomFilter")
        public var chatRoomFilter: String?

        public init(
            beforePublishConfig: Ably.Control.AzureTextModerationRulePost.BeforePublishConfig,
            target: Ably.Control.AzureTextModerationRulePost.Target,
            status: String? = nil,
            chatRoomFilter: String? = nil
        ) {
            self.beforePublishConfig = beforePublishConfig
            self.target = target
            self.status = status
            self.chatRoomFilter = chatRoomFilter
            self.ruleType = .azureTextModeration
            self.invocationMode = .beforePublish
        }

        private init(
            ruleType: Ably.Control.AzureTextModerationRulePost.RuleType,
            beforePublishConfig: Ably.Control.AzureTextModerationRulePost.BeforePublishConfig,
            invocationMode: Ably.Control.AzureTextModerationRulePost.InvocationMode,
            target: Ably.Control.AzureTextModerationRulePost.Target,
            status: String?,
            chatRoomFilter: String?
        ) {
            self.ruleType = ruleType
            self.beforePublishConfig = beforePublishConfig
            self.invocationMode = invocationMode
            self.target = target
            self.status = status
            self.chatRoomFilter = chatRoomFilter
        }
    }
}

extension Ably.Control.AzureTextModerationRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AzureTextModerationRulePost.BeforePublishConfig.FailedAction {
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

extension Ably.Control.AzureTextModerationRulePost.BeforePublishConfig.TooManyRequestsAction {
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

extension Ably.Control.AzureTextModerationRulePost.BeforePublishConfig {
    public enum FailedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case publish
        case other(String)
    }
}

extension Ably.Control.AzureTextModerationRulePost.BeforePublishConfig {
    public enum TooManyRequestsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retry
        case fail
        case other(String)
    }
}

extension Ably.Control.AzureTextModerationRulePost.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.AzureTextModerationRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureTextModeration = "azure/text-moderation"
    }
}

extension Ably.Control.AzureTextModerationRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishConfig: Hashable, Sendable, JSON.Coded {
        @Named("retryTimeout")
        public var retryTimeout: Int64
        @Named("maxRetries")
        public var maxRetries: Int64
        @Named("failedAction")
        public var failedAction: Ably.Control.AzureTextModerationRulePost.BeforePublishConfig.FailedAction
        @Named("tooManyRequestsAction")
        public var tooManyRequestsAction: Ably.Control.AzureTextModerationRulePost.BeforePublishConfig.TooManyRequestsAction

        public init(
            retryTimeout: Int64,
            maxRetries: Int64,
            failedAction: Ably.Control.AzureTextModerationRulePost.BeforePublishConfig.FailedAction,
            tooManyRequestsAction: Ably.Control.AzureTextModerationRulePost.BeforePublishConfig.TooManyRequestsAction
        ) {
            self.retryTimeout = retryTimeout
            self.maxRetries = maxRetries
            self.failedAction = failedAction
            self.tooManyRequestsAction = tooManyRequestsAction
        }
    }
}

extension Ably.Control.AzureTextModerationRulePost {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case beforePublish = "BEFORE_PUBLISH"
    }
}

extension Ably.Control.AzureTextModerationRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String
        public var endpoint: String
        public var thresholds: [String: Int64]?

        public init(apiKey: String, endpoint: String, thresholds: [String: Int64]? = nil) {
            self.apiKey = apiKey
            self.endpoint = endpoint
            self.thresholds = thresholds
        }
    }
}
