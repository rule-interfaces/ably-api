extension Ably.Control {
    @frozen public struct Token: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Ably.Control.Token: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Ably.Control.Token: CustomStringConvertible, CustomReflectable {
    public var description: String { "Ably.Control.Token(hidden)" }

    public var customMirror: Mirror { Mirror(self, children: []) }
}
