import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureTextModerationRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AzureTextModerationRuleResponse.RuleType
        public var source: Ably.Control.RuleSource
        @Named("beforePublishConfig")
        public var beforePublishConfig: Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig
        @Named("chatRoomFilter")
        public var chatRoomFilter: String
        @Named("invocationMode")
        public let invocationMode: Ably.Control.AzureTextModerationRuleResponse.InvocationMode
        public var target: Ably.Control.AzureTextModerationRuleResponse.Target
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
            beforePublishConfig: Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig,
            chatRoomFilter: String,
            target: Ably.Control.AzureTextModerationRuleResponse.Target,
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
            self.ruleType = .azureTextModeration
            self.invocationMode = .beforePublish
        }

        private init(
            ruleType: Ably.Control.AzureTextModerationRuleResponse.RuleType,
            source: Ably.Control.RuleSource,
            beforePublishConfig: Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig,
            chatRoomFilter: String,
            invocationMode: Ably.Control.AzureTextModerationRuleResponse.InvocationMode,
            target: Ably.Control.AzureTextModerationRuleResponse.Target,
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
            self.beforePublishConfig = beforePublishConfig
            self.chatRoomFilter = chatRoomFilter
            self.invocationMode = invocationMode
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

extension Ably.Control.AzureTextModerationRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig.FailedAction {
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

extension Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig.TooManyRequestsAction {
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

extension Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig {
    public enum FailedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case publish
        case other(String)
    }
}

extension Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig {
    public enum TooManyRequestsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retry
        case fail
        case other(String)
    }
}

extension Ably.Control.AzureTextModerationRuleResponse.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.AzureTextModerationRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureTextModeration = "azure/text-moderation"
    }
}

extension Ably.Control.AzureTextModerationRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishConfig: Hashable, Sendable, JSON.Coded {
        @Named("retryTimeout")
        public var retryTimeout: Int64
        @Named("maxRetries")
        public var maxRetries: Int64
        @Named("failedAction")
        public var failedAction: Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig.FailedAction
        @Named("tooManyRequestsAction")
        public var tooManyRequestsAction: Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig.TooManyRequestsAction

        public init(
            retryTimeout: Int64,
            maxRetries: Int64,
            failedAction: Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig.FailedAction,
            tooManyRequestsAction: Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig.TooManyRequestsAction
        ) {
            self.retryTimeout = retryTimeout
            self.maxRetries = maxRetries
            self.failedAction = failedAction
            self.tooManyRequestsAction = tooManyRequestsAction
        }
    }
}

extension Ably.Control.AzureTextModerationRuleResponse {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case beforePublish = "BEFORE_PUBLISH"
    }
}

extension Ably.Control.AzureTextModerationRuleResponse {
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
