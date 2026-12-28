extension Ably {
    @frozen public struct Token: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Ably.Token: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Ably.Token: CustomStringConvertible, CustomReflectable {
    public var description: String { "Ably.Token(hidden)" }

    public var customMirror: Mirror { Mirror(self, children: []) }
}
