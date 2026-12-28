import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationCounterCreate: Hashable, Sendable, JSON.Coded {
        @Named("counterCreate")
        public var counterCreate: Ably.CounterCreateData
        public var id: String?
        @Named("objectId")
        public var objectId: String?
        public var path: String?

        public init(counterCreate: Ably.CounterCreateData, id: String? = nil, objectId: String? = nil, path: String? = nil) {
            self.counterCreate = counterCreate
            self.id = id
            self.objectId = objectId
            self.path = path
        }
    }
}
