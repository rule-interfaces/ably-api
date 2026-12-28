import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IftttRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.IftttRulePatch.RuleType
        public var status: String?
        @Named("requestMode")
        public var requestMode: String?
        public var source: Ably.Control.RuleSourcePatch?
        public var target: Ably.Control.IftttRulePatch.Target?

        public init(status: String? = nil, requestMode: String? = nil, source: Ably.Control.RuleSourcePatch? = nil, target: Ably.Control.IftttRulePatch.Target? = nil) {
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .httpIfttt
        }

        private init(ruleType: Ably.Control.IftttRulePatch.RuleType, status: String?, requestMode: String?, source: Ably.Control.RuleSourcePatch?, target: Ably.Control.IftttRulePatch.Target?) {
            self.ruleType = ruleType
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.IftttRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.IftttRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpIfttt = "http/ifttt"
    }
}

extension Ably.Control.IftttRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("webhookKey")
        public var webhookKey: String?
        @Named("eventName")
        public var eventName: String?

        public init(webhookKey: String? = nil, eventName: String? = nil) {
            self.webhookKey = webhookKey
            self.eventName = eventName
        }
    }
}
