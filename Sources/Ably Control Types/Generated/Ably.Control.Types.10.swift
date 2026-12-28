public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Me: Hashable, Sendable, JSON.Coded {
        public var token: Ably.Control.Me.Token?
        public var user: Ably.Control.Me.User?
        public var account: Ably.Control.Me.Account?

        public init(token: Ably.Control.Me.Token? = nil, user: Ably.Control.Me.User? = nil, account: Ably.Control.Me.Account? = nil) {
            self.token = token
            self.user = user
            self.account = account
        }
    }
}

extension Ably.Control.Me {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var capabilities: [String]
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: String, name: String, capabilities: [String], expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.name = name
            self.capabilities = capabilities
            self.expiresAt = expiresAt
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension Ably.Control.Me {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var email: String

        public init(id: Int64, email: String) {
            self.id = id
            self.email = email
        }
    }
}

extension Ably.Control.Me {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}
