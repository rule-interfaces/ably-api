public import Ably_Control_Types

extension Ably.Control.Path {
    public struct Me: Sendable {
        package let contract: AblyControlContracts.API
    }
}

extension Ably.Control.Path {
    public var me: Ably.Control.Path.Me { .init(contract: contract) }
}

extension Ably.Control.Path.Me {
    public func get() async throws(Ably.Control.Failure) -> Ably.Control.Me { try await self.contract.me.get() }
}
