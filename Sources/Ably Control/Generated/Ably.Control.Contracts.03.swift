public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AblyControlContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var apps: AblyControlContracts.API.Accounts.Apps { get }
            var stats: AblyControlContracts.API.Accounts.Stats { get }
        }
    }
}

extension AblyControlContracts.API.Accounts: HTTP.Interface {}
