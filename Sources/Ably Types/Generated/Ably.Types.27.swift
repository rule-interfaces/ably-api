public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringValue: Hashable, Sendable, JSON.Coded {
        public var string: String
        public var encoding: String?

        public init(string: String, encoding: String? = nil) {
            self.string = string
            self.encoding = encoding
        }
    }
}
