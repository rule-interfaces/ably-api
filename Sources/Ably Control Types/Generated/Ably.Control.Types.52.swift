import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HiveDashboardRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.HiveDashboardRulePost.RuleType
        @Named("invocationMode")
        public let invocationMode: Ably.Control.HiveDashboardRulePost.InvocationMode
        public var target: Ably.Control.HiveDashboardRulePost.Target
        public var status: String?
        @Named("chatRoomFilter")
        public var chatRoomFilter: String?

        public init(target: Ably.Control.HiveDashboardRulePost.Target, status: String? = nil, chatRoomFilter: String? = nil) {
            self.target = target
            self.status = status
            self.chatRoomFilter = chatRoomFilter
            self.ruleType = .hiveDashboard
            self.invocationMode = .afterPublish
        }

        private init(
            ruleType: Ably.Control.HiveDashboardRulePost.RuleType,
            invocationMode: Ably.Control.HiveDashboardRulePost.InvocationMode,
            target: Ably.Control.HiveDashboardRulePost.Target,
            status: String?,
            chatRoomFilter: String?
        ) {
            self.ruleType = ruleType
            self.invocationMode = invocationMode
            self.target = target
            self.status = status
            self.chatRoomFilter = chatRoomFilter
        }
    }
}

extension Ably.Control.HiveDashboardRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.HiveDashboardRulePost.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.HiveDashboardRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hiveDashboard = "hive/dashboard"
    }
}

extension Ably.Control.HiveDashboardRulePost {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case afterPublish = "AFTER_PUBLISH"
    }
}

extension Ably.Control.HiveDashboardRulePost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String
        @Named("checkWatchLists")
        public var checkWatchLists: Bool?

        public init(apiKey: String, checkWatchLists: Bool? = nil) {
            self.apiKey = apiKey
            self.checkWatchLists = checkWatchLists
        }
    }
}
