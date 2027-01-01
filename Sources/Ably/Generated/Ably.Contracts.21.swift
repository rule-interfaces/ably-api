public import Ably_Types
public import JSON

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
    public func get(clientId: String? = nil, xAblyClientId: String? = nil) async throws(Ably.Failure) -> Ably.Message {
        try await self.contract.chat.rooms.messages.get(
            version: self.version,
            roomName: self.roomName,
            serial: self.serial,
            AblyContracts.API.Chat.Rooms.Messages.Request.GetQuery(clientId: clientId),
            AblyContracts.API.Chat.Rooms.Messages.Request.GetHeaders(xAblyClientId: xAblyClientId)
        )
    }

    public func replace(
        clientId: String? = nil,
        message: AblyContracts.API.Chat.Rooms.Messages.Request.Replace.Message? = nil,
        description: String? = nil,
        metadata: JSON? = nil,
        xAblyClientId: String? = nil
    ) async throws(Ably.Failure) -> Ably.Message {
        try await self.contract.chat.rooms.messages.replace(
            version: self.version,
            roomName: self.roomName,
            serial: self.serial,
            AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceQuery(clientId: clientId),
            AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceHeaders(xAblyClientId: xAblyClientId),
            AblyContracts.API.Chat.Rooms.Messages.Request.Replace(message: message, description: description, metadata: metadata)
        )
    }

    public func delete(clientId: String? = nil, description: String? = nil, metadata: JSON? = nil, xAblyClientId: String? = nil) async throws(Ably.Failure) -> Ably.Message {
        try await self.contract.chat.rooms.messages.delete(
            version: self.version,
            roomName: self.roomName,
            serial: self.serial,
            AblyContracts.API.Chat.Rooms.Messages.Request.DeleteQuery(clientId: clientId),
            AblyContracts.API.Chat.Rooms.Messages.Request.DeleteHeaders(xAblyClientId: xAblyClientId),
            AblyContracts.API.Chat.Rooms.Messages.Request.Delete(description: description, metadata: metadata)
        )
    }
}
