import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishWebhookRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.BeforePublishWebhookRuleResponse.RuleType
        @Named("invocationMode")
        public let invocationMode: Ably.Control.BeforePublishWebhookRuleResponse.InvocationMode
        @Named("beforePublishConfig")
        public var beforePublishConfig: Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig
        public var target: Ably.Control.BeforePublishWebhookRuleResponse.Target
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
            beforePublishConfig: Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig,
            target: Ably.Control.BeforePublishWebhookRuleResponse.Target,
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
            self.ruleType = .httpBeforePublish
            self.invocationMode = .beforePublish
        }

        private init(
            ruleType: Ably.Control.BeforePublishWebhookRuleResponse.RuleType,
            invocationMode: Ably.Control.BeforePublishWebhookRuleResponse.InvocationMode,
            beforePublishConfig: Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig,
            target: Ably.Control.BeforePublishWebhookRuleResponse.Target,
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

extension Ably.Control.BeforePublishWebhookRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.BeforePublishWebhookRuleResponse.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig.FailedAction {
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

extension Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig.TooManyRequestsAction {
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

extension Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig {
    public enum FailedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case publish
        case other(String)
    }
}

extension Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig {
    public enum TooManyRequestsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retry
        case fail
        case other(String)
    }
}

extension Ably.Control.BeforePublishWebhookRuleResponse.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}

extension Ably.Control.BeforePublishWebhookRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpBeforePublish = "http/before-publish"
    }
}

extension Ably.Control.BeforePublishWebhookRuleResponse {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case beforePublish = "BEFORE_PUBLISH"
    }
}

extension Ably.Control.BeforePublishWebhookRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishConfig: Hashable, Sendable, JSON.Coded {
        @Named("retryTimeout")
        public var retryTimeout: Int64
        @Named("maxRetries")
        public var maxRetries: Int64
        @Named("failedAction")
        public var failedAction: Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig.FailedAction
        @Named("tooManyRequestsAction")
        public var tooManyRequestsAction: Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig.TooManyRequestsAction

        public init(
            retryTimeout: Int64,
            maxRetries: Int64,
            failedAction: Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig.FailedAction,
            tooManyRequestsAction: Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig.TooManyRequestsAction
        ) {
            self.retryTimeout = retryTimeout
            self.maxRetries = maxRetries
            self.failedAction = failedAction
            self.tooManyRequestsAction = tooManyRequestsAction
        }
    }
}

extension Ably.Control.BeforePublishWebhookRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var headers: [Ably.Control.BeforePublishWebhookRuleResponse.Target.Headers]?
        public var format: String?

        public init(url: String, headers: [Ably.Control.BeforePublishWebhookRuleResponse.Target.Headers]? = nil, format: String? = nil) {
            self.url = url
            self.headers = headers
            self.format = format
        }
    }
}
