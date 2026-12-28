import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishWebhookRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.BeforePublishWebhookRulePost.RuleType
        @Named("beforePublishConfig")
        public var beforePublishConfig: Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig
        @Named("invocationMode")
        public let invocationMode: Ably.Control.BeforePublishWebhookRulePost.InvocationMode
        public var target: Ably.Control.BeforePublishWebhookRulePost.Target
        public var status: String?
        @Named("chatRoomFilter")
        public var chatRoomFilter: String?

        public init(
            beforePublishConfig: Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig,
            target: Ably.Control.BeforePublishWebhookRulePost.Target,
            status: String? = nil,
            chatRoomFilter: String? = nil
        ) {
            self.beforePublishConfig = beforePublishConfig
            self.target = target
            self.status = status
            self.chatRoomFilter = chatRoomFilter
            self.ruleType = .httpBeforePublish
            self.invocationMode = .beforePublish
        }

        private init(
            ruleType: Ably.Control.BeforePublishWebhookRulePost.RuleType,
            beforePublishConfig: Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig,
            invocationMode: Ably.Control.BeforePublishWebhookRulePost.InvocationMode,
            target: Ably.Control.BeforePublishWebhookRulePost.Target,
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

extension Ably.Control.BeforePublishWebhookRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig.FailedAction {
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

extension Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig.TooManyRequestsAction {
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

extension Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig {
    public enum FailedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case publish
        case other(String)
    }
}

extension Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig {
    public enum TooManyRequestsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retry
        case fail
        case other(String)
    }
}

extension Ably.Control.BeforePublishWebhookRulePost.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.BeforePublishWebhookRulePost.Target {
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

extension Ably.Control.BeforePublishWebhookRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpBeforePublish = "http/before-publish"
    }
}

extension Ably.Control.BeforePublishWebhookRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishConfig: Hashable, Sendable, JSON.Coded {
        @Named("retryTimeout")
        public var retryTimeout: Int64
        @Named("maxRetries")
        public var maxRetries: Int64
        @Named("failedAction")
        public var failedAction: Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig.FailedAction
        @Named("tooManyRequestsAction")
        public var tooManyRequestsAction: Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig.TooManyRequestsAction

        public init(
            retryTimeout: Int64,
            maxRetries: Int64,
            failedAction: Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig.FailedAction,
            tooManyRequestsAction: Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig.TooManyRequestsAction
        ) {
            self.retryTimeout = retryTimeout
            self.maxRetries = maxRetries
            self.failedAction = failedAction
            self.tooManyRequestsAction = tooManyRequestsAction
        }
    }
}

extension Ably.Control.BeforePublishWebhookRulePost {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case beforePublish = "BEFORE_PUBLISH"
    }
}

extension Ably.Control.BeforePublishWebhookRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var headers: [Ably.Control.BeforePublishWebhookRulePost.Target.Headers]?

        public init(url: String, headers: [Ably.Control.BeforePublishWebhookRulePost.Target.Headers]? = nil) {
            self.url = url
            self.headers = headers
        }
    }
}
