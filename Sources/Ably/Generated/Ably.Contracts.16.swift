public import Ably_Types

extension Ably.Path {
    public struct ChatStep: Sendable {
        package let contract: AblyContracts.API
        package let version: String
    }
}

extension Ably.Path {
    public func chat(_ version: String) -> Ably.Path.ChatStep { .init(contract: contract, version: version) }
}
