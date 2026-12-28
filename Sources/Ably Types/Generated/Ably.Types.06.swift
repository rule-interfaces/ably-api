public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageReactions: Hashable, Sendable, JSON.Coded {
        public var unique: [String: Ably.SummaryClientIdList]?
        public var distinct: [String: Ably.SummaryClientIdList]?
        public var multiple: [String: Ably.SummaryClientIdCounts]?

        public init(unique: [String: Ably.SummaryClientIdList]? = nil, distinct: [String: Ably.SummaryClientIdList]? = nil, multiple: [String: Ably.SummaryClientIdCounts]? = nil) {
            self.unique = unique
            self.distinct = distinct
            self.multiple = multiple
        }
    }
}
