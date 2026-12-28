public import Ably_Control_Types

extension Ably.Control.Path.App {
    public struct Queues: Sendable {
        package let contract: AblyControlContracts.API
        package let appId: String
    }
}

extension Ably.Control.Path.App {
    public var queues: Ably.Control.Path.App.Queues { .init(contract: contract, appId: appId) }
}

extension Ably.Control.Path.App.Queues {
    public func list() async throws(Ably.Control.Failure) -> [Ably.Control.QueueResponse] { try await self.contract.apps.queues.list(appId: self.appId) }

    public func create(name: String, ttl: Int64, maxLength: Int64, region: String) async throws(Ably.Control.Failure) -> Ably.Control.QueueResponse {
        try await self.contract.apps.queues.create(appId: self.appId, AblyControlContracts.API.Apps.Queues.Request.Create(name: name, ttl: ttl, maxLength: maxLength, region: region))
    }
}
