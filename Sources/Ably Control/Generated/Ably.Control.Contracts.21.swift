public import Ably_Control_Types

extension Ably.Control.Path.App {
    public struct Namespaces: Sendable {
        package let contract: AblyControlContracts.API
        package let appId: String
    }
}

extension Ably.Control.Path.App {
    public var namespaces: Ably.Control.Path.App.Namespaces { .init(contract: contract, appId: appId) }
}

extension Ably.Control.Path.App.Namespaces {
    public func list() async throws(Ably.Control.Failure) -> [Ably.Control.NamespaceResponse] { try await self.contract.apps.namespaces.list(appId: self.appId) }

    public func create(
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
    ) async throws(Ably.Control.Failure) -> Ably.Control.NamespaceResponse {
        try await self.contract.apps.namespaces.create(
            appId: self.appId,
            AblyControlContracts.API.Apps.Namespaces.Request.Create(
                id: id,
                authenticated: authenticated,
                persisted: persisted,
                persistLast: persistLast,
                pushEnabled: pushEnabled,
                batchingEnabled: batchingEnabled,
                batchingInterval: batchingInterval,
                conflationEnabled: conflationEnabled,
                conflationInterval: conflationInterval,
                conflationKey: conflationKey,
                tlsOnly: tlsOnly,
                exposeTimeserial: exposeTimeserial,
                mutableMessages: mutableMessages,
                populateChannelRegistry: populateChannelRegistry
            )
        )
    }
}
