import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishWebhookRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.BeforePublishWebhookRulePatch.RuleType
        public var status: String?
        @Named("beforePublishConfig")
        public var beforePublishConfig: Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig?
        @Named("invocationMode")
        public var invocationMode: String?
        @Named("chatRoomFilter")
        public var chatRoomFilter: String?
        public var target: Ably.Control.BeforePublishWebhookRulePatch.Target?

        public init(
            status: String? = nil,
            beforePublishConfig: Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig? = nil,
            invocationMode: String? = nil,
            chatRoomFilter: String? = nil,
            target: Ably.Control.BeforePublishWebhookRulePatch.Target? = nil
        ) {
            self.status = status
            self.beforePublishConfig = beforePublishConfig
            self.invocationMode = invocationMode
            self.chatRoomFilter = chatRoomFilter
            self.target = target
            self.ruleType = .httpBeforePublish
        }

        private init(
            ruleType: Ably.Control.BeforePublishWebhookRulePatch.RuleType,
            status: String?,
            beforePublishConfig: Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig?,
            invocationMode: String?,
            chatRoomFilter: String?,
            target: Ably.Control.BeforePublishWebhookRulePatch.Target?
        ) {
            self.ruleType = ruleType
            self.status = status
            self.beforePublishConfig = beforePublishConfig
            self.invocationMode = invocationMode
            self.chatRoomFilter = chatRoomFilter
            self.target = target
        }
    }
}

extension Ably.Control.BeforePublishWebhookRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig.FailedAction {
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

extension Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig.TooManyRequestsAction {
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

extension Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig {
    public enum FailedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reject
        case publish
        case other(String)
    }
}

extension Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig {
    public enum TooManyRequestsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retry
        case fail
        case other(String)
    }
}

extension Ably.Control.BeforePublishWebhookRulePatch.Target {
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

extension Ably.Control.BeforePublishWebhookRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpBeforePublish = "http/before-publish"
    }
}

extension Ably.Control.BeforePublishWebhookRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeforePublishConfig: Hashable, Sendable, JSON.Coded {
        @Named("retryTimeout")
        public var retryTimeout: Int64
        @Named("maxRetries")
        public var maxRetries: Int64
        @Named("failedAction")
        public var failedAction: Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig.FailedAction
        @Named("tooManyRequestsAction")
        public var tooManyRequestsAction: Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig.TooManyRequestsAction

        public init(
            retryTimeout: Int64,
            maxRetries: Int64,
            failedAction: Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig.FailedAction,
            tooManyRequestsAction: Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig.TooManyRequestsAction
        ) {
            self.retryTimeout = retryTimeout
            self.maxRetries = maxRetries
            self.failedAction = failedAction
            self.tooManyRequestsAction = tooManyRequestsAction
        }
    }
}

extension Ably.Control.BeforePublishWebhookRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var headers: [Ably.Control.BeforePublishWebhookRulePatch.Target.Headers]?

        public init(url: String, headers: [Ably.Control.BeforePublishWebhookRulePatch.Target.Headers]? = nil) {
            self.url = url
            self.headers = headers
        }
    }
}
