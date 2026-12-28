public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveCounter: Hashable, Sendable, JSON.Coded {
        public var data: Ably.NumberValue

        public init(data: Ably.NumberValue) {
            self.data = data
        }
    }
}
