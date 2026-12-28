public import Ably_Types

extension Ably {
    public struct Path: Sendable {
        package let contract: AblyContracts.API

        public init(_ api: AblyContracts.API) { contract = api }
    }
}
