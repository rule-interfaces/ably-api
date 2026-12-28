import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationMapSet: Hashable, Sendable, JSON.Coded {
        @Named("mapSet")
        public var mapSet: Ably.MapSetData
        public var id: String?
        @Named("objectId")
        public var objectId: String?
        public var path: String?

        public init(mapSet: Ably.MapSetData, id: String? = nil, objectId: String? = nil, path: String? = nil) {
            self.mapSet = mapSet
            self.id = id
            self.objectId = objectId
            self.path = path
        }
    }
}
