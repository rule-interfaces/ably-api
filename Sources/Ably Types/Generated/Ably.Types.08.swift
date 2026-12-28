public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMapV2: Hashable, Sendable, JSON.Coded {
        public var entries: [String: Ably.LiveMapEntryV2]
        public var semantics: String?

        public init(entries: [String: Ably.LiveMapEntryV2], semantics: String? = nil) {
            self.entries = entries
            self.semantics = semantics
        }
    }
}
