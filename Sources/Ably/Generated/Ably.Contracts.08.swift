public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AblyContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var rooms: AblyContracts.API.Chat.Rooms { get }
        }
    }
}

extension AblyContracts.API.Chat: HTTP.Interface {}
