public import Ably_Control_Types

extension Ably.Control.Path {
    public struct Accounts: Sendable {
        package let contract: AblyControlContracts.API
    }
}

extension Ably.Control.Path {
    public var accounts: Ably.Control.Path.Accounts { .init(contract: contract) }
}
