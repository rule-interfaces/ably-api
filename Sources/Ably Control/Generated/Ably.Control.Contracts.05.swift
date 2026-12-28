public import Ably_Control_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AblyControlContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            func list(appId: String) async throws(Ably.Control.Failure) -> [Ably.Control.NamespaceResponse]
            func create(appId: String, _ request: AblyControlContracts.API.Apps.Namespaces.Request.Create) async throws(Ably.Control.Failure) -> Ably.Control.NamespaceResponse
            func update(appId: String, namespaceId: String, _ request: AblyControlContracts.API.Apps.Namespaces.Request.Update) async throws(Ably.Control.Failure) -> Ably.Control.NamespaceResponse
            func delete(appId: String, namespaceId: String) async throws(Ably.Control.Failure)
        }
    }
}

extension AblyControlContracts.API.Apps.Namespaces: HTTP.Interface {}

extension AblyControlContracts.API.Apps.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apps"
        \.appId
        "namespaces"
    }
}

extension AblyControlContracts.API.Apps.Namespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps"
        \.appId
        "namespaces"
        HTTP.Body.json(AblyControlContracts.API.Apps.Namespaces.Request.Create.self)
    }
}

extension AblyControlContracts.API.Apps.Namespaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/apps"
        \.appId
        "namespaces"
        \.namespaceId
        HTTP.Body.json(AblyControlContracts.API.Apps.Namespaces.Request.Update.self)
    }
}

extension AblyControlContracts.API.Apps.Namespaces.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/apps"
        \.appId
        "namespaces"
        \.namespaceId
    }
}

extension AblyControlContracts.API.Apps.Namespaces {
    public enum Request {}
}

extension AblyControlContracts.API.Apps.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var authenticated: Bool?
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
            id: String,
            authenticated: Bool? = nil,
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
            self.id = id
            self.authenticated = authenticated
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

extension AblyControlContracts.API.Apps.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var authenticated: Bool?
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
            authenticated: Bool? = nil,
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
            self.authenticated = authenticated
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
