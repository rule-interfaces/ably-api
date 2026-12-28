import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PulsarTokenAuth: Hashable, Sendable, JSON.Coded {
        @Named("authenticationMode")
        public let authenticationMode: Ably.Control.PulsarTokenAuth.AuthenticationMode
        public var token: String

        public init(token: String) {
            self.token = token
            self.authenticationMode = .token
        }

        private init(authenticationMode: Ably.Control.PulsarTokenAuth.AuthenticationMode, token: String) {
            self.authenticationMode = authenticationMode
            self.token = token
        }
    }
}

extension Ably.Control.PulsarTokenAuth.AuthenticationMode {
    public var description: String { rawValue }
}

extension Ably.Control.PulsarTokenAuth {
    public enum AuthenticationMode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case token
    }
}
