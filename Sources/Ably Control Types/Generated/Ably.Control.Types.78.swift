import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleSource: Hashable, Sendable, JSON.Coded {
        @Named("channelFilter")
        public var channelFilter: String
        public var type: String

        public init(channelFilter: String, type: String) {
            self.channelFilter = channelFilter
            self.type = type
        }
    }
}
