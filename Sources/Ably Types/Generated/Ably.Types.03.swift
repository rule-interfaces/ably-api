import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectIdValue: Hashable, Sendable, JSON.Coded {
        @Named("objectId")
        public var objectId: String

        public init(objectId: String) {
            self.objectId = objectId
        }
    }
}
