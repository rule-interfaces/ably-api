public import Ably_Control_Types

extension Ably.Control.Path {
    public struct Account: Sendable {
        package let contract: AblyControlContracts.API
        package let accountId: String
    }
}

extension Ably.Control.Path {
    public func account(_ accountId: String) -> Ably.Control.Path.Account { .init(contract: contract, accountId: accountId) }
}
