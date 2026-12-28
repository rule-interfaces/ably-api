import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummaryClientIdCounts: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        @Named("clientIds")
        public var clientIds: [String: Int64]?
        @Named("totalUnidentified")
        public var totalUnidentified: Int64?
        public var clipped: Bool?
        @Named("totalClientIds")
        public var totalClientIds: Int64?

        public init(total: Int64? = nil, clientIds: [String: Int64]? = nil, totalUnidentified: Int64? = nil, clipped: Bool? = nil, totalClientIds: Int64? = nil) {
            self.total = total
            self.clientIds = clientIds
            self.totalUnidentified = totalUnidentified
            self.clipped = clipped
            self.totalClientIds = totalClientIds
        }
    }
}
