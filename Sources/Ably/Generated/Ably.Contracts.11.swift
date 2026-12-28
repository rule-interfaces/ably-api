public import Ably_Types

extension Ably.Path {
    public struct Channels: Sendable {
        package let contract: AblyContracts.API
    }
}

extension Ably.Path {
    public var channels: Ably.Path.Channels { .init(contract: contract) }
}
