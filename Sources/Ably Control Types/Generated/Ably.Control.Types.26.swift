import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngressPostgresOutboxRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.IngressPostgresOutboxRuleResponse.RuleType
        public var target: Ably.Control.IngressPostgresOutboxRuleResponse.Target
        public var id: String?
        @Named("appId")
        public var appId: String?
        public var version: String?
        public var status: String?
        public var created: Int64?
        public var modified: Int64?
        @Named("_links")
        public var links: JSON?

        public init(
            target: Ably.Control.IngressPostgresOutboxRuleResponse.Target,
            id: String? = nil,
            appId: String? = nil,
            version: String? = nil,
            status: String? = nil,
            created: Int64? = nil,
            modified: Int64? = nil,
            links: JSON? = nil
        ) {
            self.target = target
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.links = links
            self.ruleType = .ingressPostgresOutbox
        }

        private init(
            ruleType: Ably.Control.IngressPostgresOutboxRuleResponse.RuleType,
            target: Ably.Control.IngressPostgresOutboxRuleResponse.Target,
            id: String?,
            appId: String?,
            version: String?,
            status: String?,
            created: Int64?,
            modified: Int64?,
            links: JSON?
        ) {
            self.ruleType = ruleType
            self.target = target
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.links = links
        }
    }
}

extension Ably.Control.IngressPostgresOutboxRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.IngressPostgresOutboxRuleResponse.Target.SslMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prefer": .prefer
            case "require": .require
            case "verify-ca": .verifyCa
            case "verify-full": .verifyFull
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prefer: "prefer"
        case .require: "require"
        case .verifyCa: "verify-ca"
        case .verifyFull: "verify-full"
        case .other(let value): value
        }
    }
}

extension Ably.Control.IngressPostgresOutboxRuleResponse.Target {
    public enum SslMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefer
        case require
        case verifyCa
        case verifyFull
        case other(String)
    }
}

extension Ably.Control.IngressPostgresOutboxRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ingressPostgresOutbox = "ingress-postgres-outbox"
    }
}

extension Ably.Control.IngressPostgresOutboxRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String?
        @Named("outboxTableSchema")
        public var outboxTableSchema: String?
        @Named("outboxTableName")
        public var outboxTableName: String?
        @Named("nodesTableSchema")
        public var nodesTableSchema: String?
        @Named("nodesTableName")
        public var nodesTableName: String?
        @Named("sslMode")
        public var sslMode: Ably.Control.IngressPostgresOutboxRuleResponse.Target.SslMode?
        @Named("sslRootCert")
        public var sslRootCert: String?

        public init(
            url: String? = nil,
            outboxTableSchema: String? = nil,
            outboxTableName: String? = nil,
            nodesTableSchema: String? = nil,
            nodesTableName: String? = nil,
            sslMode: Ably.Control.IngressPostgresOutboxRuleResponse.Target.SslMode? = nil,
            sslRootCert: String? = nil
        ) {
            self.url = url
            self.outboxTableSchema = outboxTableSchema
            self.outboxTableName = outboxTableName
            self.nodesTableSchema = nodesTableSchema
            self.nodesTableName = nodesTableName
            self.sslMode = sslMode
            self.sslRootCert = sslRootCert
        }
    }
}
