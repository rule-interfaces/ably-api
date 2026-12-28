public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CounterIncData: Hashable, Sendable, JSON.Coded {
        public var number: Double

        public init(number: Double) {
            self.number = number
        }
    }
}
