import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationMapCreate: Hashable, Sendable, JSON.Coded {
        @Named("mapCreate")
        public var mapCreate: Ably.MapCreateData
        public var id: String?
        @Named("objectId")
        public var objectId: String?
        public var path: String?

        public init(mapCreate: Ably.MapCreateData, id: String? = nil, objectId: String? = nil, path: String? = nil) {
            self.mapCreate = mapCreate
            self.id = id
            self.objectId = objectId
            self.path = path
        }
    }
}
