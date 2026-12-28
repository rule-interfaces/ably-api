import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IftttRulePost: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.IftttRulePost.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.IftttRulePost.Target
        public var status: String?

        public init(requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.IftttRulePost.Target, status: String? = nil) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
            self.ruleType = .httpIfttt
        }

        private init(ruleType: Ably.Control.IftttRulePost.RuleType, requestMode: String, source: Ably.Control.RuleSource, target: Ably.Control.IftttRulePost.Target, status: String?) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.status = status
        }
    }
}

extension Ably.Control.IftttRulePost.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.IftttRulePost {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpIfttt = "http/ifttt"
    }
}

extension Ably.Control.IftttRulePost {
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
