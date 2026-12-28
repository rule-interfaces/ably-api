extension Ably {
    @frozen public struct Key: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Ably.Key: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Ably.Key: CustomStringConvertible, CustomReflectable {
    public var description: String { "Ably.Key(hidden)" }

    public var customMirror: Mirror { Mirror(self, children: []) }
}
