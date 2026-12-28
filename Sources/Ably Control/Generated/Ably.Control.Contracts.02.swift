public import Ably_Control_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AblyControlContracts.API.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: AblyControlContracts.API.Accounts.Stats.Request.ListQuery) async throws(Ably.Control.Failure) -> [Ably.Control.AccountStatsResponse]
        }
    }
}

extension AblyControlContracts.API.Accounts.Stats: HTTP.Interface {}

extension AblyControlContracts.API.Accounts.Stats.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        \.accountId
        "stats"
        HTTP.Query.form(AblyControlContracts.API.Accounts.Stats.Request.ListQuery.self)
    }
}

extension AblyControlContracts.API.Accounts.Stats {
    public enum Request {}
}

extension AblyControlContracts.API.Accounts.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var start: Int64?
        public var end: Int64?
        public var unit: AblyControlContracts.API.Accounts.Stats.Request.ListQuery.Unit?
        public var direction: AblyControlContracts.API.Accounts.Stats.Request.ListQuery.Direction?
        public var limit: Int64?

        public init(
            start: Int64? = nil,
            end: Int64? = nil,
            unit: AblyControlContracts.API.Accounts.Stats.Request.ListQuery.Unit? = nil,
            direction: AblyControlContracts.API.Accounts.Stats.Request.ListQuery.Direction? = nil,
            limit: Int64? = nil
        ) {
            self.start = start
            self.end = end
            self.unit = unit
            self.direction = direction
            self.limit = limit
        }
    }
}

extension AblyControlContracts.API.Accounts.Stats.Request.ListQuery.Unit {
    public var description: String { rawValue }
}

extension AblyControlContracts.API.Accounts.Stats.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension AblyControlContracts.API.Accounts.Stats.Request.ListQuery {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minute
        case hour
        case day
        case month
    }
}

extension AblyControlContracts.API.Accounts.Stats.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case forwards
        case backwards
    }
}
