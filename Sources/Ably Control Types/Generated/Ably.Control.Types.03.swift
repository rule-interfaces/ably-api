import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyResponse: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String?
        public var id: String?
        public var name: String?
        @Named("revocableTokens")
        public var revocableTokens: Bool?
        public var status: Int64?
        public var key: String?
        public var capability: [String: [String]]?
        public var created: Int64?
        public var modified: Int64?

        public init(
            appId: String? = nil,
            id: String? = nil,
            name: String? = nil,
            revocableTokens: Bool? = nil,
            status: Int64? = nil,
            key: String? = nil,
            capability: [String: [String]]? = nil,
            created: Int64? = nil,
            modified: Int64? = nil
        ) {
            self.appId = appId
            self.id = id
            self.name = name
            self.revocableTokens = revocableTokens
            self.status = status
            self.key = key
            self.capability = capability
            self.created = created
            self.modified = modified
        }
    }
}
