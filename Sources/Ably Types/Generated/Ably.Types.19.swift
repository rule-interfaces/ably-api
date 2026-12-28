import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationCounterInc: Hashable, Sendable, JSON.Coded {
        @Named("counterInc")
        public var counterInc: Ably.CounterIncData
        public var id: String?
        @Named("objectId")
        public var objectId: String?
        public var path: String?

        public init(counterInc: Ably.CounterIncData, id: String? = nil, objectId: String? = nil, path: String? = nil) {
            self.counterInc = counterInc
            self.id = id
            self.objectId = objectId
            self.path = path
        }
    }
}
