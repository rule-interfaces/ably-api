public import Ably_Types
public import HTTP
public import HTTP_Router_Reply

extension Ably.Path.ChatStep.Room {
    public struct Messages: Sendable {
        package let contract: AblyContracts.API
        package let version: String
        package let roomName: String
    }
}

extension Ably.Path.ChatStep.Room {
    public var messages: Ably.Path.ChatStep.Room.Messages { .init(contract: contract, version: version, roomName: roomName) }
}

extension Ably.Path.ChatStep.Room.Messages {
    public func list(
        _ query: AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery,
        _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.ListHeaders
    ) async throws(Ably.Failure) -> [Ably.Message] {
        try await self.contract.chat.rooms.messages.list(version: self.version, roomName: self.roomName, query, headers).body
    }

    public func create(
        _ query: AblyContracts.API.Chat.Rooms.Messages.Request.CreateQuery,
        _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.CreateHeaders,
        _ request: AblyContracts.API.Chat.Rooms.Messages.Request.Create
    ) async throws(Ably.Failure) -> Ably.Message {
        try await self.contract.chat.rooms.messages.create(version: self.version, roomName: self.roomName, query, headers, request)
    }

    public func listReply(
        _ query: AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery,
        _ headers: AblyContracts.API.Chat.Rooms.Messages.Request.ListHeaders
    ) async throws(Ably.Failure) -> HTTP.Reply.Message<AblyContracts.API.Chat.Rooms.Messages.Reply.ListHeaders, [Ably.Message]> {
        try await self.contract.chat.rooms.messages.list(version: self.version, roomName: self.roomName, query, headers)
    }
}
