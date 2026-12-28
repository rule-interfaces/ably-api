public import Ably_Types

extension Ably.Path {
    public struct Chat: Sendable {
        package let contract: AblyContracts.API
    }
}

extension Ably.Path {
    public var chat: Ably.Path.Chat { .init(contract: contract) }
}
