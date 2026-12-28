public import Ably_Control_Types

extension Ably.Control.Path.App {
    public struct Stats: Sendable {
        package let contract: AblyControlContracts.API
        package let appId: String
    }
}

extension Ably.Control.Path.App {
    public var stats: Ably.Control.Path.App.Stats { .init(contract: contract, appId: appId) }
}

extension Ably.Control.Path.App.Stats {
    public func list(
        start: Int64? = nil,
        end: Int64? = nil,
        unit: AblyControlContracts.API.Apps.Stats.Request.ListQuery.Unit? = nil,
        direction: AblyControlContracts.API.Apps.Stats.Request.ListQuery.Direction? = nil,
        limit: Int64? = nil
    ) async throws(Ably.Control.Failure) -> [Ably.Control.AppStatsResponse] {
        try await self.contract.apps.stats.list(appId: self.appId, AblyControlContracts.API.Apps.Stats.Request.ListQuery(start: start, end: end, unit: unit, direction: direction, limit: limit))
    }
}
