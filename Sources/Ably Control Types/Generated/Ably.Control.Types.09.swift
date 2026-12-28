import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppStatsResponse: Hashable, Sendable, JSON.Coded {
        @Named("intervalId")
        public var intervalId: String?
        public var unit: String?
        @Named("appId")
        public var appId: String?
        public var schema: String?
        public var entries: JSON?

        public init(intervalId: String? = nil, unit: String? = nil, appId: String? = nil, schema: String? = nil, entries: JSON? = nil) {
            self.intervalId = intervalId
            self.unit = unit
            self.appId = appId
            self.schema = schema
            self.entries = entries
        }
    }
}
