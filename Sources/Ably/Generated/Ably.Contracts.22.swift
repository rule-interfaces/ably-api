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
        _ query: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateQuery,
        _ headers: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateHeaders,
        _ request: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create
    ) async throws(Ably.Failure) -> AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply.Create {
        try await self.contract.chat.rooms.messages.reactions.create(version: self.version, roomName: self.roomName, serial: self.serial, query, headers, request)
    }

    public func delete(
        _ query: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery,
        _ headers: AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteHeaders
    ) async throws(Ably.Failure) -> AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply.Delete {
        try await self.contract.chat.rooms.messages.reactions.delete(version: self.version, roomName: self.roomName, serial: self.serial, query, headers)
    }
}
