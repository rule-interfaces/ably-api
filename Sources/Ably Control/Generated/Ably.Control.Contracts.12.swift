public import Ably_Control_Types

extension Ably.Control {
    public struct Path: Sendable {
        package let contract: AblyControlContracts.API

        public init(_ api: AblyControlContracts.API) { contract = api }
    }
}
