import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishResponse: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: String
        public var channel: String
        @Named("objectIds")
        public var objectIds: [String]

        public init(messageId: String, channel: String, objectIds: [String]) {
            self.messageId = messageId
            self.channel = channel
            self.objectIds = objectIds
        }
    }
}
