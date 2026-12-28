import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var id: String?
        public var name: String?
        public var status: String?
        @Named("tlsOnly")
        public var tlsOnly: Bool?
        @Named("apnsUseSandboxEndpoint")
        public var apnsUseSandboxEndpoint: Bool?
        @Named("apnsAuthType")
        public var apnsAuthType: Ably.Control.AppResponse.ApnsAuthType?
        @Named("apnsCertificateConfigured")
        public var apnsCertificateConfigured: Bool?
        @Named("apnsSigningKeyConfigured")
        public var apnsSigningKeyConfigured: Bool?
        @Named("apnsIssuerKey")
        public var apnsIssuerKey: String?
        @Named("apnsSigningKeyId")
        public var apnsSigningKeyId: String?
        @Named("apnsTopicHeader")
        public var apnsTopicHeader: String?
        @Named("fcmProjectId")
        public var fcmProjectId: String?
        @Named("fcmServiceAccountConfigured")
        public var fcmServiceAccountConfigured: Bool?
        public var created: Int64?
        public var modified: Int64?
        @Named("_links")
        public var links: JSON?

        public init(
            accountId: String? = nil,
            id: String? = nil,
            name: String? = nil,
            status: String? = nil,
            tlsOnly: Bool? = nil,
            apnsUseSandboxEndpoint: Bool? = nil,
            apnsAuthType: Ably.Control.AppResponse.ApnsAuthType? = nil,
            apnsCertificateConfigured: Bool? = nil,
            apnsSigningKeyConfigured: Bool? = nil,
            apnsIssuerKey: String? = nil,
            apnsSigningKeyId: String? = nil,
            apnsTopicHeader: String? = nil,
            fcmProjectId: String? = nil,
            fcmServiceAccountConfigured: Bool? = nil,
            created: Int64? = nil,
            modified: Int64? = nil,
            links: JSON? = nil
        ) {
            self.accountId = accountId
            self.id = id
            self.name = name
            self.status = status
            self.tlsOnly = tlsOnly
            self.apnsUseSandboxEndpoint = apnsUseSandboxEndpoint
            self.apnsAuthType = apnsAuthType
            self.apnsCertificateConfigured = apnsCertificateConfigured
            self.apnsSigningKeyConfigured = apnsSigningKeyConfigured
            self.apnsIssuerKey = apnsIssuerKey
            self.apnsSigningKeyId = apnsSigningKeyId
            self.apnsTopicHeader = apnsTopicHeader
            self.fcmProjectId = fcmProjectId
            self.fcmServiceAccountConfigured = fcmServiceAccountConfigured
            self.created = created
            self.modified = modified
            self.links = links
        }
    }
}

extension Ably.Control.AppResponse.ApnsAuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "certificate": .certificate
            case "token": .token
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .certificate: "certificate"
        case .token: "token"
        case .other(let value): value
        }
    }
}

extension Ably.Control.AppResponse {
    public enum ApnsAuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case certificate
        case token
        case other(String)
    }
}
