public import Ably_Control_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AblyControlContracts.API.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Ably.Control.Failure) -> [Ably.Control.AppResponse]
            func create(accountId: String, _ request: AblyControlContracts.API.Accounts.Apps.Request.Create) async throws(Ably.Control.Failure) -> Ably.Control.AppResponse
        }
    }
}

extension AblyControlContracts.API.Accounts.Apps: HTTP.Interface {}

extension AblyControlContracts.API.Accounts.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        \.accountId
        "apps"
    }
}

extension AblyControlContracts.API.Accounts.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        \.accountId
        "apps"
        HTTP.Body.json(AblyControlContracts.API.Accounts.Apps.Request.Create.self)
    }
}

extension AblyControlContracts.API.Accounts.Apps {
    public enum Request {}
}

extension AblyControlContracts.API.Accounts.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var status: String?
        @Named("tlsOnly")
        public var tlsOnly: Bool?
        @Named("fcmKey")
        public var fcmKey: String?
        @Named("fcmServiceAccount")
        public var fcmServiceAccount: String?
        @Named("fcmProjectId")
        public var fcmProjectId: String?
        @Named("apnsCertificate")
        public var apnsCertificate: String?
        @Named("apnsPrivateKey")
        public var apnsPrivateKey: String?
        @Named("apnsUseSandboxEndpoint")
        public var apnsUseSandboxEndpoint: Bool?
        @Named("apnsAuthType")
        public var apnsAuthType: AblyControlContracts.API.Accounts.Apps.Request.Create.ApnsAuthType?
        @Named("apnsSigningKey")
        public var apnsSigningKey: String?
        @Named("apnsSigningKeyId")
        public var apnsSigningKeyId: String?
        @Named("apnsIssuerKey")
        public var apnsIssuerKey: String?
        @Named("apnsTopicHeader")
        public var apnsTopicHeader: String?

        public init(
            name: String,
            status: String? = nil,
            tlsOnly: Bool? = nil,
            fcmKey: String? = nil,
            fcmServiceAccount: String? = nil,
            fcmProjectId: String? = nil,
            apnsCertificate: String? = nil,
            apnsPrivateKey: String? = nil,
            apnsUseSandboxEndpoint: Bool? = nil,
            apnsAuthType: AblyControlContracts.API.Accounts.Apps.Request.Create.ApnsAuthType? = nil,
            apnsSigningKey: String? = nil,
            apnsSigningKeyId: String? = nil,
            apnsIssuerKey: String? = nil,
            apnsTopicHeader: String? = nil
        ) {
            self.name = name
            self.status = status
            self.tlsOnly = tlsOnly
            self.fcmKey = fcmKey
            self.fcmServiceAccount = fcmServiceAccount
            self.fcmProjectId = fcmProjectId
            self.apnsCertificate = apnsCertificate
            self.apnsPrivateKey = apnsPrivateKey
            self.apnsUseSandboxEndpoint = apnsUseSandboxEndpoint
            self.apnsAuthType = apnsAuthType
            self.apnsSigningKey = apnsSigningKey
            self.apnsSigningKeyId = apnsSigningKeyId
            self.apnsIssuerKey = apnsIssuerKey
            self.apnsTopicHeader = apnsTopicHeader
        }
    }
}

extension AblyControlContracts.API.Accounts.Apps.Request.Create.ApnsAuthType {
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

extension AblyControlContracts.API.Accounts.Apps.Request.Create {
    public enum ApnsAuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case certificate
        case token
        case other(String)
    }
}
