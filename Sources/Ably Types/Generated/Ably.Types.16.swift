import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationMapRemove: Hashable, Sendable, JSON.Coded {
        @Named("mapRemove")
        public var mapRemove: Ably.MapRemoveData
        public var id: String?
        @Named("objectId")
        public var objectId: String?
        public var path: String?

        public init(mapRemove: Ably.MapRemoveData, id: String? = nil, objectId: String? = nil, path: String? = nil) {
            self.mapRemove = mapRemove
            self.id = id
            self.objectId = objectId
            self.path = path
        }
    }
}
