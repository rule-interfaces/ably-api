import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngressPostgresOutboxRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.IngressPostgresOutboxRulePatch.RuleType
        public var target: Ably.Control.IngressPostgresOutboxRulePatch.Target
        public var status: String?

        public init(target: Ably.Control.IngressPostgresOutboxRulePatch.Target, status: String? = nil) {
            self.target = target
            self.status = status
            self.ruleType = .ingressPostgresOutbox
        }

        private init(ruleType: Ably.Control.IngressPostgresOutboxRulePatch.RuleType, target: Ably.Control.IngressPostgresOutboxRulePatch.Target, status: String?) {
            self.ruleType = ruleType
            self.target = target
            self.status = status
        }
    }
}

extension Ably.Control.IngressPostgresOutboxRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.IngressPostgresOutboxRulePatch.Target.SslMode {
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

extension Ably.Control.IngressPostgresOutboxRulePatch.Target {
    public enum SslMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefer
        case require
        case verifyCa
        case verifyFull
        case other(String)
    }
}

extension Ably.Control.IngressPostgresOutboxRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ingressPostgresOutbox = "ingress-postgres-outbox"
    }
}

extension Ably.Control.IngressPostgresOutboxRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("outboxTableSchema")
        public var outboxTableSchema: String
        @Named("outboxTableName")
        public var outboxTableName: String
        @Named("nodesTableSchema")
        public var nodesTableSchema: String
        @Named("nodesTableName")
        public var nodesTableName: String
        @Named("sslMode")
        public var sslMode: Ably.Control.IngressPostgresOutboxRulePatch.Target.SslMode
        @Named("sslRootCert")
        public var sslRootCert: String?

        public init(
            url: String,
            outboxTableSchema: String,
            outboxTableName: String,
            nodesTableSchema: String,
            nodesTableName: String,
            sslMode: Ably.Control.IngressPostgresOutboxRulePatch.Target.SslMode,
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
