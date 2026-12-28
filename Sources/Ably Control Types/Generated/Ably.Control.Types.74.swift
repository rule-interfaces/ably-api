import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HiveDashboardRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.HiveDashboardRulePatch.RuleType
        public var status: String?
        @Named("invocationMode")
        public var invocationMode: String?
        @Named("chatRoomFilter")
        public var chatRoomFilter: String?
        public var target: Ably.Control.HiveDashboardRulePatch.Target?

        public init(status: String? = nil, invocationMode: String? = nil, chatRoomFilter: String? = nil, target: Ably.Control.HiveDashboardRulePatch.Target? = nil) {
            self.status = status
            self.invocationMode = invocationMode
            self.chatRoomFilter = chatRoomFilter
            self.target = target
            self.ruleType = .hiveDashboard
        }

        private init(ruleType: Ably.Control.HiveDashboardRulePatch.RuleType, status: String?, invocationMode: String?, chatRoomFilter: String?, target: Ably.Control.HiveDashboardRulePatch.Target?) {
            self.ruleType = ruleType
            self.status = status
            self.invocationMode = invocationMode
            self.chatRoomFilter = chatRoomFilter
            self.target = target
        }
    }
}

extension Ably.Control.HiveDashboardRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.HiveDashboardRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hiveDashboard = "hive/dashboard"
    }
}

extension Ably.Control.HiveDashboardRulePatch {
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
