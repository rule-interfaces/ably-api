public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AblyContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            var object: AblyContracts.API.Channels.Object { get }
        }
    }
}

extension AblyContracts.API.Channels: HTTP.Interface {}
