public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BooleanValue: Hashable, Sendable, JSON.Coded {
        public var boolean: Bool

        public init(boolean: Bool) {
            self.boolean = boolean
        }
    }
}
