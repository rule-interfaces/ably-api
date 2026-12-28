import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureTextModerationRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AzureTextModerationRulePatch.RuleType
        @Named("beforePublishConfig")
        public var beforePublishConfig: Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig
        @Named("invocationMode")
        public let invocationMode: Ably.Control.AzureTextModerationRulePatch.InvocationMode
        public var target: Ably.Control.AzureTextModerationRulePatch.Target
        public var status: String?
        @Named("chatRoomFilter")
        public var chatRoomFilter: String?

        public init(
            beforePublishConfig: Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig,
            target: Ably.Control.AzureTextModerationRulePatch.Target,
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
            ruleType: Ably.Control.AzureTextModerationRulePatch.RuleType,
            beforePublishConfig: Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig,
            invocationMode: Ably.Control.AzureTextModerationRulePatch.InvocationMode,
            target: Ably.Control.AzureTextModerationRulePatch.Target,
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

extension Ably.Control.AzureTextModerationRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig.FailedAction {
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

extension Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig.TooManyRequestsAction {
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

extension Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig {
    public enum FailedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case publish
        case other(String)
    }
}

extension Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig {
    public enum TooManyRequestsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retry
        case fail
        case other(String)
    }
}

extension Ably.Control.AzureTextModerationRulePatch.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.AzureTextModerationRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureTextModeration = "azure/text-moderation"
    }
}

extension Ably.Control.AzureTextModerationRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishConfig: Hashable, Sendable, JSON.Coded {
        @Named("retryTimeout")
        public var retryTimeout: Int64
        @Named("maxRetries")
        public var maxRetries: Int64
        @Named("failedAction")
        public var failedAction: Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig.FailedAction
        @Named("tooManyRequestsAction")
        public var tooManyRequestsAction: Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig.TooManyRequestsAction

        public init(
            retryTimeout: Int64,
            maxRetries: Int64,
            failedAction: Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig.FailedAction,
            tooManyRequestsAction: Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig.TooManyRequestsAction
        ) {
            self.retryTimeout = retryTimeout
            self.maxRetries = maxRetries
            self.failedAction = failedAction
            self.tooManyRequestsAction = tooManyRequestsAction
        }
    }
}

extension Ably.Control.AzureTextModerationRulePatch {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case beforePublish = "BEFORE_PUBLISH"
    }
}

extension Ably.Control.AzureTextModerationRulePatch {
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
