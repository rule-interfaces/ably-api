public import Ably_Control_Types

extension Ably.Control.Path.Account {
    public struct Stats: Sendable {
        package let contract: AblyControlContracts.API
        package let accountId: String
    }
}

extension Ably.Control.Path.Account {
    public var stats: Ably.Control.Path.Account.Stats { .init(contract: contract, accountId: accountId) }
}

extension Ably.Control.Path.Account.Stats {
    public func list(
        start: Int64? = nil,
        end: Int64? = nil,
        unit: AblyControlContracts.API.Accounts.Stats.Request.ListQuery.Unit? = nil,
        direction: AblyControlContracts.API.Accounts.Stats.Request.ListQuery.Direction? = nil,
        limit: Int64? = nil
    ) async throws(Ably.Control.Failure) -> [Ably.Control.AccountStatsResponse] {
        try await self.contract.accounts.stats.list(
            accountId: self.accountId,
            AblyControlContracts.API.Accounts.Stats.Request.ListQuery(start: start, end: end, unit: unit, direction: direction, limit: limit)
        )
    }
}
