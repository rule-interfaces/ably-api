public import Ably_Types

extension Ably.Path.Channel {
    public struct ObjectStep: Sendable {
        package let contract: AblyContracts.API
        package let channelId: String
        package let objectId: String
    }
}

extension Ably.Path.Channel {
    public func object(_ objectId: String) -> Ably.Path.Channel.ObjectStep { .init(contract: contract, channelId: channelId, objectId: objectId) }
}

extension Ably.Path.Channel.ObjectStep {
    public func get(compact: Bool? = nil, path: String? = nil) async throws(Ably.Failure) -> AblyContracts.API.Channels.Object.Reply.GetChannelIdObjectId {
        try await self.contract.channels.object.get(
            channelId: self.channelId,
            objectId: self.objectId,
            AblyContracts.API.Channels.Object.Request.GetChannelIdObjectIdQuery(compact: compact, path: path)
        )
    }
}
