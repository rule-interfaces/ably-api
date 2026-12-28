public import Ably_Control_Types

extension Ably.Control.Path.App {
    public struct Queue: Sendable {
        package let contract: AblyControlContracts.API
        package let appId: String
        package let queueId: String
    }
}

extension Ably.Control.Path.App {
    public func queue(_ queueId: String) -> Ably.Control.Path.App.Queue { .init(contract: contract, appId: appId, queueId: queueId) }
}

extension Ably.Control.Path.App.Queue {
    public func delete() async throws(Ably.Control.Failure) { try await self.contract.apps.queues.delete(appId: self.appId, queueId: self.queueId) }
}
