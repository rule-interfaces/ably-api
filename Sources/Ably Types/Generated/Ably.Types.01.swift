import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMapObjectV2: Hashable, Sendable, JSON.Coded {
        @Named("objectId")
        public var objectId: String
        public var map: Ably.LiveMapV2

        public init(objectId: String, map: Ably.LiveMapV2) {
            self.objectId = objectId
            self.map = map
        }
    }
}
