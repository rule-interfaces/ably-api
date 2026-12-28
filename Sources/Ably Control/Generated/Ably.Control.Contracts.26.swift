public import Ably_Control_Types

extension Ably.Control.Path.App {
    public struct Namespace: Sendable {
        package let contract: AblyControlContracts.API
        package let appId: String
        package let namespaceId: String
    }
}

extension Ably.Control.Path.App {
    public func namespace(_ namespaceId: String) -> Ably.Control.Path.App.Namespace { .init(contract: contract, appId: appId, namespaceId: namespaceId) }
}

extension Ably.Control.Path.App.Namespace {
    public func update(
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
        try await self.contract.apps.namespaces.update(
            appId: self.appId,
            namespaceId: self.namespaceId,
            AblyControlContracts.API.Apps.Namespaces.Request.Update(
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

    public func delete() async throws(Ably.Control.Failure) { try await self.contract.apps.namespaces.delete(appId: self.appId, namespaceId: self.namespaceId) }
}
