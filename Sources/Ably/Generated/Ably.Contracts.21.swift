public import Ably_Types

extension Ably.Path.ChatStep.Room {
    public struct Message: Sendable {
        package let contract: AblyContracts.API
        package let version: String
        package let roomName: String
        package let serial: String
    }
}

extension Ably.Path.ChatStep.Room {
    public func message(_ serial: String) -> Ably.Path.ChatStep.Room.Message { .init(contract: contract, version: version, roomName: roomName, serial: serial) }
}

extension Ably.Path.ChatStep.Room.Message {
    public func get(_ query: AblyContracts.API.Chat.Rooms.Messages.Request.GetQuery, _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.GetHeaders) async throws(Ably.Failure) -> Ably.Message {
        try await self.contract.chat.rooms.messages.get(version: self.version, roomName: self.roomName, serial: self.serial, query, headers)
    }

    public func replace(
        _ query: AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceQuery,
        _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceHeaders,
        _ request: AblyContracts.API.Chat.Rooms.Messages.Request.Replace
    ) async throws(Ably.Failure) -> Ably.Message {
        try await self.contract.chat.rooms.messages.replace(version: self.version, roomName: self.roomName, serial: self.serial, query, headers, request)
    }

    public func delete(
        _ query: AblyContracts.API.Chat.Rooms.Messages.Request.DeleteQuery,
        _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.DeleteHeaders,
        _ request: AblyContracts.API.Chat.Rooms.Messages.Request.Delete
    ) async throws(Ably.Failure) -> Ably.Message {
        try await self.contract.chat.rooms.messages.delete(version: self.version, roomName: self.roomName, serial: self.serial, query, headers, request)
    }
}
