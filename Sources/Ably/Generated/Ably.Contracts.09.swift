public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AblyContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var channels: AblyContracts.API.Channels { get }
            var chat: AblyContracts.API.Chat { get }
        }
    }
}

extension AblyContracts.API: HTTP.Interface {}
