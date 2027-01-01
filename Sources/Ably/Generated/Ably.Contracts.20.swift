public import Ably_Types

extension Ably.Path.ChatStep.Room {
    public struct Occupancy: Sendable {
        package let contract: AblyContracts.API
        package let version: String
        package let roomName: String
    }
}

extension Ably.Path.ChatStep.Room {
    public var occupancy: Ably.Path.ChatStep.Room.Occupancy { .init(contract: contract, version: version, roomName: roomName) }
}

extension Ably.Path.ChatStep.Room.Occupancy {
    public func get(clientId: String? = nil, xAblyClientId: String? = nil) async throws(Ably.Failure) -> AblyContracts.API.Chat.Rooms.Occupancy.Reply.Get {
        try await self.contract.chat.rooms.occupancy.get(
            version: self.version,
            roomName: self.roomName,
            AblyContracts.API.Chat.Rooms.Occupancy.Request.GetQuery(clientId: clientId),
            AblyContracts.API.Chat.Rooms.Occupancy.Request.GetHeaders(xAblyClientId: xAblyClientId)
        )
    }
}
