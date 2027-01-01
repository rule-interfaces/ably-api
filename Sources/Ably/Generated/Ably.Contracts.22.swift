public import Ably_Types

extension Ably.Path.ChatStep.Room.Message {
    public struct Reactions: Sendable {
        package let contract: AblyContracts.API
        package let version: String
        package let roomName: String
        package let serial: String
    }
}

extension Ably.Path.ChatStep.Room.Message {
    public var reactions: Ably.Path.ChatStep.Room.Message.Reactions { .init(contract: contract, version: version, roomName: roomName, serial: serial) }
}

extension Ably.Path.ChatStep.Room.Message.Reactions {
    public func create(
        type: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create.TypeValue,
        name: String,
        clientId: String? = nil,
        count: Int64? = nil,
        xAblyClientId: String? = nil
    ) async throws(Ably.Failure) -> AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply.Create {
        try await self.contract.chat.rooms.messages.reactions.create(
            version: self.version,
            roomName: self.roomName,
            serial: self.serial,
            AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateQuery(clientId: clientId),
            AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateHeaders(xAblyClientId: xAblyClientId),
            AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create(type: type, name: name, count: count)
        )
    }

    public func delete(
        type: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery.TypeValue,
        name: String,
        clientId: String? = nil,
        xAblyClientId: String? = nil
    ) async throws(Ably.Failure) -> AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply.Delete {
        try await self.contract.chat.rooms.messages.reactions.delete(
            version: self.version,
            roomName: self.roomName,
            serial: self.serial,
            AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery(type: type, name: name, clientId: clientId),
            AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteHeaders(xAblyClientId: xAblyClientId)
        )
    }
}
