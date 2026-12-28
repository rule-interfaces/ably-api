import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BodyguardTextModerationRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.BodyguardTextModerationRulePatch.RuleType
        @Named("beforePublishConfig")
        public var beforePublishConfig: Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig
        @Named("invocationMode")
        public let invocationMode: Ably.Control.BodyguardTextModerationRulePatch.InvocationMode
        public var target: Ably.Control.BodyguardTextModerationRulePatch.Target
        public var status: String?
        @Named("chatRoomFilter")
        public var chatRoomFilter: String?

        public init(
            beforePublishConfig: Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig,
            target: Ably.Control.BodyguardTextModerationRulePatch.Target,
            status: String? = nil,
            chatRoomFilter: String? = nil
        ) {
            self.beforePublishConfig = beforePublishConfig
            self.target = target
            self.status = status
            self.chatRoomFilter = chatRoomFilter
            self.ruleType = .bodyguardTextModeration
            self.invocationMode = .beforePublish
        }

        private init(
            ruleType: Ably.Control.BodyguardTextModerationRulePatch.RuleType,
            beforePublishConfig: Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig,
            invocationMode: Ably.Control.BodyguardTextModerationRulePatch.InvocationMode,
            target: Ably.Control.BodyguardTextModerationRulePatch.Target,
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

extension Ably.Control.BodyguardTextModerationRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig.FailedAction {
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

extension Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig.TooManyRequestsAction {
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

extension Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig {
    public enum FailedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case publish
        case other(String)
    }
}

extension Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig {
    public enum TooManyRequestsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retry
        case fail
        case other(String)
    }
}

extension Ably.Control.BodyguardTextModerationRulePatch.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.BodyguardTextModerationRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bodyguardTextModeration = "bodyguard/text-moderation"
    }
}

extension Ably.Control.BodyguardTextModerationRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishConfig: Hashable, Sendable, JSON.Coded {
        @Named("retryTimeout")
        public var retryTimeout: Int64
        @Named("maxRetries")
        public var maxRetries: Int64
        @Named("failedAction")
        public var failedAction: Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig.FailedAction
        @Named("tooManyRequestsAction")
        public var tooManyRequestsAction: Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig.TooManyRequestsAction

        public init(
            retryTimeout: Int64,
            maxRetries: Int64,
            failedAction: Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig.FailedAction,
            tooManyRequestsAction: Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig.TooManyRequestsAction
        ) {
            self.retryTimeout = retryTimeout
            self.maxRetries = maxRetries
            self.failedAction = failedAction
            self.tooManyRequestsAction = tooManyRequestsAction
        }
    }
}

extension Ably.Control.BodyguardTextModerationRulePatch {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case beforePublish = "BEFORE_PUBLISH"
    }
}

extension Ably.Control.BodyguardTextModerationRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String
        @Named("channelId")
        public var channelId: String?
        @Named("apiUrl")
        public var apiUrl: String?
        @Named("defaultLanguage")
        public var defaultLanguage: String?

        public init(apiKey: String, channelId: String? = nil, apiUrl: String? = nil, defaultLanguage: String? = nil) {
            self.apiKey = apiKey
            self.channelId = channelId
            self.apiUrl = apiUrl
            self.defaultLanguage = defaultLanguage
        }
    }
}
