public import Ably_Types

extension Ably.Path.ChatStep {
    public struct Rooms: Sendable {
        package let contract: AblyContracts.API
        package let version: String
    }
}

extension Ably.Path.ChatStep {
    public var rooms: Ably.Path.ChatStep.Rooms { .init(contract: contract, version: version) }
}
