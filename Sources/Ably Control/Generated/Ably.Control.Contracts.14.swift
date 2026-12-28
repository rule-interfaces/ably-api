public import Ably_Control_Types

extension Ably.Control.Path {
    public struct Apps: Sendable {
        package let contract: AblyControlContracts.API
    }
}

extension Ably.Control.Path {
    public var apps: Ably.Control.Path.Apps { .init(contract: contract) }
}
