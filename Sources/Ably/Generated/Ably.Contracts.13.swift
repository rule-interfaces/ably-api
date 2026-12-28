public import Ably_Types

extension Ably.Path {
    public struct Channel: Sendable {
        package let contract: AblyContracts.API
        package let channelId: String
    }
}

extension Ably.Path {
    public func channel(_ channelId: String) -> Ably.Path.Channel { .init(contract: contract, channelId: channelId) }
}
