public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CounterCreateData: Hashable, Sendable, JSON.Coded {
        public var count: Double

        public init(count: Double) {
            self.count = count
        }
    }
}
