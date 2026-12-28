import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HiveDashboardRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.HiveDashboardRuleResponse.RuleType
        @Named("invocationMode")
        public let invocationMode: Ably.Control.HiveDashboardRuleResponse.InvocationMode
        public var target: Ably.Control.HiveDashboardRuleResponse.Target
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
            target: Ably.Control.HiveDashboardRuleResponse.Target,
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
            self.ruleType = .hiveDashboard
            self.invocationMode = .afterPublish
        }

        private init(
            ruleType: Ably.Control.HiveDashboardRuleResponse.RuleType,
            invocationMode: Ably.Control.HiveDashboardRuleResponse.InvocationMode,
            target: Ably.Control.HiveDashboardRuleResponse.Target,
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

extension Ably.Control.HiveDashboardRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.HiveDashboardRuleResponse.InvocationMode {
    public var description: String { rawValue }
}

extension Ably.Control.HiveDashboardRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hiveDashboard = "hive/dashboard"
    }
}

extension Ably.Control.HiveDashboardRuleResponse {
    public enum InvocationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case afterPublish = "AFTER_PUBLISH"
    }
}

extension Ably.Control.HiveDashboardRuleResponse {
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
