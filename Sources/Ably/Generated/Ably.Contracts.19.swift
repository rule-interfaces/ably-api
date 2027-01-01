public import Ably_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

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
        limit: Int64? = nil,
        fromSerial: String? = nil,
        orderBy: AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery.OrderBy? = nil,
        clientId: String? = nil,
        xAblyClientId: String? = nil
    ) async throws(Ably.Failure) -> [Ably.Message] {
        try await self.contract.chat.rooms.messages.list(
            version: self.version,
            roomName: self.roomName,
            AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery(limit: limit, fromSerial: fromSerial, orderBy: orderBy, clientId: clientId),
            AblyContracts.API.Chat.Rooms.Messages.Request.ListHeaders(xAblyClientId: xAblyClientId)
        ).body
    }

    public func create(text: String, clientId: String? = nil, headers: JSON? = nil, metadata: JSON? = nil, xAblyClientId: String? = nil) async throws(Ably.Failure) -> Ably.Message {
        try await self.contract.chat.rooms.messages.create(
            version: self.version,
            roomName: self.roomName,
            AblyContracts.API.Chat.Rooms.Messages.Request.CreateQuery(clientId: clientId),
            AblyContracts.API.Chat.Rooms.Messages.Request.CreateHeaders(xAblyClientId: xAblyClientId),
            AblyContracts.API.Chat.Rooms.Messages.Request.Create(text: text, headers: headers, metadata: metadata)
        )
    }

    public func listReply(
        limit: Int64? = nil,
        fromSerial: String? = nil,
        orderBy: AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery.OrderBy? = nil,
        clientId: String? = nil,
        xAblyClientId: String? = nil
    ) async throws(Ably.Failure) -> HTTP.Reply.Message<AblyContracts.API.Chat.Rooms.Messages.Reply.ListHeaders, [Ably.Message]> {
        try await self.contract.chat.rooms.messages.list(
            version: self.version,
            roomName: self.roomName,
            AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery(limit: limit, fromSerial: fromSerial, orderBy: orderBy, clientId: clientId),
            AblyContracts.API.Chat.Rooms.Messages.Request.ListHeaders(xAblyClientId: xAblyClientId)
        )
    }
}
