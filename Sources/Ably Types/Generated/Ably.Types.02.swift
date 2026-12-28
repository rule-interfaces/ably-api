import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveCounterObjectV2: Hashable, Sendable, JSON.Coded {
        @Named("objectId")
        public var objectId: String
        public var counter: Ably.LiveCounter

        public init(objectId: String, counter: Ably.LiveCounter) {
            self.objectId = objectId
            self.counter = counter
        }
    }
}
