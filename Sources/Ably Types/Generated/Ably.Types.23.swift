public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MapCreateData: Hashable, Sendable, JSON.Coded {
        public var semantics: Int64
        public var entries: [String: Ably.MapCreateData.Entries]

        public init(semantics: Int64, entries: [String: Ably.MapCreateData.Entries]) {
            self.semantics = semantics
            self.entries = entries
        }
    }
}

extension Ably.MapCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var data: Ably.PrimitiveValue

        public init(data: Ably.PrimitiveValue) {
            self.data = data
        }
    }
}
