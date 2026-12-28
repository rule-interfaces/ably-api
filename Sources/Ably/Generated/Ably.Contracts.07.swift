public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AblyContracts.API.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rooms: Rooms.Interface, Sendable {
        public protocol Interface {
            var messages: AblyContracts.API.Chat.Rooms.Messages { get }
            var occupancy: AblyContracts.API.Chat.Rooms.Occupancy { get }
        }
    }
}

extension AblyContracts.API.Chat.Rooms: HTTP.Interface {}
