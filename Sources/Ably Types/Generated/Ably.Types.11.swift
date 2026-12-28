import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummaryClientIdList: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        @Named("clientIds")
        public var clientIds: [String]?
        public var clipped: Bool?

        public init(total: Int64? = nil, clientIds: [String]? = nil, clipped: Bool? = nil) {
            self.total = total
            self.clientIds = clientIds
            self.clipped = clipped
        }
    }
}
