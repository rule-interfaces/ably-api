public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MapSetData: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: Ably.PrimitiveValue

        public init(key: String, value: Ably.PrimitiveValue) {
            self.key = key
            self.value = value
        }
    }
}
