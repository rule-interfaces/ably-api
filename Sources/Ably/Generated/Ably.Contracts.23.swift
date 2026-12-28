public import Ably_Types

extension Ably.Path.ChatStep.Room.Message {
    public struct ClientReactions: Sendable {
        package let contract: AblyContracts.API
        package let version: String
        package let roomName: String
        package let serial: String
    }
}

extension Ably.Path.ChatStep.Room.Message {
    public var clientReactions: Ably.Path.ChatStep.Room.Message.ClientReactions { .init(contract: contract, version: version, roomName: roomName, serial: serial) }
}

extension Ably.Path.ChatStep.Room.Message.ClientReactions {
    public func get(
        _ query: AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetQuery,
        _ headers: AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetHeaders
    ) async throws(Ably.Failure) -> Ably.MessageReactions {
        try await self.contract.chat.rooms.messages.clientReactions.get(version: self.version, roomName: self.roomName, serial: self.serial, query, headers)
    }
}
