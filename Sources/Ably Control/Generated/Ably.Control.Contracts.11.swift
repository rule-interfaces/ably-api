public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AblyControlContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accounts: AblyControlContracts.API.Accounts { get }
            var apps: AblyControlContracts.API.Apps { get }
            var me: AblyControlContracts.API.Me { get }
        }
    }
}

extension AblyControlContracts.API: HTTP.Interface {}
