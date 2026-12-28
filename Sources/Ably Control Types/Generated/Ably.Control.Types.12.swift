import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IftttRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.IftttRuleResponse.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.IftttRuleResponse.Target
        public var status: String?
        public var id: String?
        @Named("appId")
        public var appId: String?
        public var version: String?
        public var created: Int64?
        public var modified: Int64?
        @Named("_links")
        public var links: JSON?

        public init(
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.IftttRuleResponse.Target,
            status: String? = nil,
            id: String? = nil,
            appId: String? = nil,
            version: String? = nil,
            created: Int64? = nil,
            modified: Int64? = nil,
            links: JSON? = nil
        ) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
            self.id = id
            self.appId = appId
            self.version = version
            self.created = created
            self.modified = modified
            self.links = links
            self.ruleType = .httpIfttt
        }

        private init(
            ruleType: Ably.Control.IftttRuleResponse.RuleType,
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.IftttRuleResponse.Target,
            status: String?,
            id: String?,
            appId: String?,
            version: String?,
            created: Int64?,
            modified: Int64?,
            links: JSON?
        ) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
            self.id = id
            self.appId = appId
            self.version = version
            self.created = created
            self.modified = modified
            self.links = links
        }
    }
}

extension Ably.Control.IftttRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.IftttRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpIfttt = "http/ifttt"
    }
}

extension Ably.Control.IftttRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("webhookKey")
        public var webhookKey: String
        @Named("eventName")
        public var eventName: String

        public init(webhookKey: String, eventName: String) {
            self.webhookKey = webhookKey
            self.eventName = eventName
        }
    }
}
