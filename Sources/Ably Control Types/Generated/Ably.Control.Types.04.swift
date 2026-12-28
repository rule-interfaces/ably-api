import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceResponse: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String?
        public var authenticated: Bool?
        public var created: Int64?
        public var modified: Int64?
        public var id: String?
        public var persisted: Bool?
        @Named("persistLast")
        public var persistLast: Bool?
        @Named("pushEnabled")
        public var pushEnabled: Bool?
        @Named("batchingEnabled")
        public var batchingEnabled: Bool?
        @Named("batchingInterval")
        public var batchingInterval: Int64?
        @Named("conflationEnabled")
        public var conflationEnabled: Bool?
        @Named("conflationInterval")
        public var conflationInterval: Int64?
        @Named("conflationKey")
        public var conflationKey: String?
        @Named("tlsOnly")
        public var tlsOnly: Bool?
        @Named("exposeTimeserial")
        public var exposeTimeserial: Bool?
        @Named("mutableMessages")
        public var mutableMessages: Bool?
        @Named("populateChannelRegistry")
        public var populateChannelRegistry: Bool?

        public init(
            appId: String? = nil,
            authenticated: Bool? = nil,
            created: Int64? = nil,
            modified: Int64? = nil,
            id: String? = nil,
            persisted: Bool? = nil,
            persistLast: Bool? = nil,
            pushEnabled: Bool? = nil,
            batchingEnabled: Bool? = nil,
            batchingInterval: Int64? = nil,
            conflationEnabled: Bool? = nil,
            conflationInterval: Int64? = nil,
            conflationKey: String? = nil,
            tlsOnly: Bool? = nil,
            exposeTimeserial: Bool? = nil,
            mutableMessages: Bool? = nil,
            populateChannelRegistry: Bool? = nil
        ) {
            self.appId = appId
            self.authenticated = authenticated
            self.created = created
            self.modified = modified
            self.id = id
            self.persisted = persisted
            self.persistLast = persistLast
            self.pushEnabled = pushEnabled
            self.batchingEnabled = batchingEnabled
            self.batchingInterval = batchingInterval
            self.conflationEnabled = conflationEnabled
            self.conflationInterval = conflationInterval
            self.conflationKey = conflationKey
            self.tlsOnly = tlsOnly
            self.exposeTimeserial = exposeTimeserial
            self.mutableMessages = mutableMessages
            self.populateChannelRegistry = populateChannelRegistry
        }
    }
}
