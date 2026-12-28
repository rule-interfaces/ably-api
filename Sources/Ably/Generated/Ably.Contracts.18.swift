public import Ably_Types

extension Ably.Path.ChatStep {
    public struct Room: Sendable {
        package let contract: AblyContracts.API
        package let version: String
        package let roomName: String
    }
}

extension Ably.Path.ChatStep {
    public func room(_ roomName: String) -> Ably.Path.ChatStep.Room { .init(contract: contract, version: version, roomName: roomName) }
}
