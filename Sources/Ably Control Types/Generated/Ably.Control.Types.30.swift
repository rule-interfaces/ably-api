import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BodyguardTextModerationRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.BodyguardTextModerationRuleResponse.RuleType
        public var source: Ably.Control.RuleSource
        @Named("invocationMode")
        public let invocationMode: Ably.Control.BodyguardTextModerationRuleResponse.InvocationMode
        @Named("beforePublishConfig")
        public var beforePublishConfig: Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig
        @Named("chatRoomFilter")
        public var chatRoomFilter: String
        public var target: Ably.Control.BodyguardTextModerationRuleResponse.Target
        public var id: String?
        @Named("appId")
        public var appId: String?
        public var version: String?
        public var status: String?
        public var created: Int64?
        public var modified: Int64?
        @Named("_links")
        public var links: JSON?

        public init(
            source: Ably.Control.RuleSource,
            beforePublishConfig: Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig,
            chatRoomFilter: String,
            target: Ably.Control.BodyguardTextModerationRuleResponse.Target,
            id: String? = nil,
            appId: String? = nil,
            version: String? = nil,
            status: String? = nil,
            created: Int64? = nil,
            modified: Int64? = nil,
            links: JSON? = nil
        ) {
            self.source = source
            self.beforePublishConfig = beforePublishConfig
            self.chatRoomFilter = chatRoomFilter
            self.target = target
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.links = links
            self.ruleType = .bodyguardTextModeration
            self.invocationMode = .beforePublish
        }

        private init(
            ruleType: Ably.Control.BodyguardTextModerationRuleResponse.RuleType,
            source: Ably.Control.RuleSource,
            invocationMode: Ably.Control.BodyguardTextModerationRuleResponse.InvocationMode,
            beforePublishConfig: Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig,
            chatRoomFilter: String,
            target: Ably.Control.BodyguardTextModerationRuleResponse.Target,
            id: String?,
            appId: String?,
            version: String?,
            status: String?,
            created: Int64?,
            modified: Int64?,
            links: JSON?
        ) {
            self.ruleType = ruleType
            self.source = source
            self.invocationMode = invocationMode
            self.beforePublishConfig = beforePublishConfig
            self.chatRoomFilter = chatRoomFilter
            self.target = target
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.links = links
        }
    }
}

extension Ably.Control.BodyguardTextModerationRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.BodyguardTextModerationRuleResponse.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig.FailedAction {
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

extension Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig.TooManyRequestsAction {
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

extension Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig {
    public enum FailedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case publish
        case other(String)
    }
}

extension Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig {
    public enum TooManyRequestsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retry
        case fail
        case other(String)
    }
}

extension Ably.Control.BodyguardTextModerationRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bodyguardTextModeration = "bodyguard/text-moderation"
    }
}

extension Ably.Control.BodyguardTextModerationRuleResponse {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case beforePublish = "BEFORE_PUBLISH"
    }
}

extension Ably.Control.BodyguardTextModerationRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishConfig: Hashable, Sendable, JSON.Coded {
        @Named("retryTimeout")
        public var retryTimeout: Int64
        @Named("maxRetries")
        public var maxRetries: Int64
        @Named("failedAction")
        public var failedAction: Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig.FailedAction
        @Named("tooManyRequestsAction")
        public var tooManyRequestsAction: Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig.TooManyRequestsAction

        public init(
            retryTimeout: Int64,
            maxRetries: Int64,
            failedAction: Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig.FailedAction,
            tooManyRequestsAction: Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig.TooManyRequestsAction
        ) {
            self.retryTimeout = retryTimeout
            self.maxRetries = maxRetries
            self.failedAction = failedAction
            self.tooManyRequestsAction = tooManyRequestsAction
        }
    }
}

extension Ably.Control.BodyguardTextModerationRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String
        @Named("apiUrl")
        public var apiUrl: String?
        @Named("channelId")
        public var channelId: String?
        @Named("defaultLanguage")
        public var defaultLanguage: String?

        public init(apiKey: String, apiUrl: String? = nil, channelId: String? = nil, defaultLanguage: String? = nil) {
            self.apiKey = apiKey
            self.apiUrl = apiUrl
            self.channelId = channelId
            self.defaultLanguage = defaultLanguage
        }
    }
}
