public import Ably_Types

extension Ably.Path.Channel {
    public struct Object: Sendable {
        package let contract: AblyContracts.API
        package let channelId: String
    }
}

extension Ably.Path.Channel {
    public var object: Ably.Path.Channel.Object { .init(contract: contract, channelId: channelId) }
}

extension Ably.Path.Channel.Object {
    public func get(compact: Bool? = nil, path: String? = nil) async throws(Ably.Failure) -> AblyContracts.API.Channels.Object.Reply.GetChannelIdQuery {
        try await self.contract.channels.object.get(channelId: self.channelId, AblyContracts.API.Channels.Object.Request.GetChannelIdQuery(compact: compact, path: path))
    }

    public func publish(_ request: Ably.OperationRequest) async throws(Ably.Failure) -> Ably.PublishResponse { try await self.contract.channels.object.publish(channelId: self.channelId, request) }
}
