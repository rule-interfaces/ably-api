import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountStatsResponse: Hashable, Sendable, JSON.Coded {
        @Named("intervalId")
        public var intervalId: String?
        public var unit: String?
        @Named("accountId")
        public var accountId: String?
        public var schema: String?
        public var entries: JSON?

        public init(intervalId: String? = nil, unit: String? = nil, accountId: String? = nil, schema: String? = nil, entries: JSON? = nil) {
            self.intervalId = intervalId
            self.unit = unit
            self.accountId = accountId
            self.schema = schema
            self.entries = entries
        }
    }
}
