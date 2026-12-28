public import Ably_Control_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AblyControlContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var keys: AblyControlContracts.API.Apps.Keys { get }
            var namespaces: AblyControlContracts.API.Apps.Namespaces { get }
            var queues: AblyControlContracts.API.Apps.Queues { get }
            var rules: AblyControlContracts.API.Apps.Rules { get }
            var stats: AblyControlContracts.API.Apps.Stats { get }
            func update(appId: String, _ request: AblyControlContracts.API.Apps.Request.Update) async throws(Ably.Control.Failure) -> Ably.Control.AppResponse
            func delete(appId: String) async throws(Ably.Control.Failure)
            func pkcs12(appId: String, _ request: AblyControlContracts.API.Apps.Request.Pkcs12) async throws(Ably.Control.Failure) -> Ably.Control.AppResponse
        }
    }
}

extension AblyControlContracts.API.Apps: HTTP.Interface {}

extension AblyControlContracts.API.Apps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/apps"
        \.appId
        HTTP.Body.json(AblyControlContracts.API.Apps.Request.Update.self)
    }
}

extension AblyControlContracts.API.Apps.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/apps"
        \.appId
    }
}

extension AblyControlContracts.API.Apps.Pkcs12: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps"
        \.appId
        "pkcs12"
        HTTP.Body.multipart(AblyControlContracts.API.Apps.Request.Pkcs12.self)
    }
}

extension AblyControlContracts.API.Apps {
    public enum Request {}
}

extension AblyControlContracts.API.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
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
        public var apnsAuthType: AblyControlContracts.API.Apps.Request.Update.ApnsAuthType?
        @Named("apnsSigningKey")
        public var apnsSigningKey: String?
        @Named("apnsSigningKeyId")
        public var apnsSigningKeyId: String?
        @Named("apnsIssuerKey")
        public var apnsIssuerKey: String?
        @Named("apnsTopicHeader")
        public var apnsTopicHeader: String?

        public init(
            name: String? = nil,
            status: String? = nil,
            tlsOnly: Bool? = nil,
            fcmKey: String? = nil,
            fcmServiceAccount: String? = nil,
            fcmProjectId: String? = nil,
            apnsCertificate: String? = nil,
            apnsPrivateKey: String? = nil,
            apnsUseSandboxEndpoint: Bool? = nil,
            apnsAuthType: AblyControlContracts.API.Apps.Request.Update.ApnsAuthType? = nil,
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

extension AblyControlContracts.API.Apps.Request {
    public struct Pkcs12: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var p12File: HTTP.Body.Multipart.File
        public var p12Pass: String

        public init(p12File: HTTP.Body.Multipart.File, p12Pass: String) {
            self.p12File = p12File
            self.p12Pass = p12Pass
        }
    }
}

extension AblyControlContracts.API.Apps.Request.Update.ApnsAuthType {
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

extension AblyControlContracts.API.Apps.Request.Update {
    public enum ApnsAuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case certificate
        case token
        case other(String)
    }
}

extension AblyControlContracts.API.Apps.Request.Pkcs12 {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let p12File = files["p12File"]?.first else { return nil }
        self.init(p12File: p12File, p12Pass: values.p12Pass)
    }

    public var values: Values { .init(p12Pass: p12Pass) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["p12File"] = [p12File]
        return parts
    }
}

extension AblyControlContracts.API.Apps.Request.Pkcs12 {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("p12Pass")
        public var p12Pass: String

        public init(p12Pass: String) {
            self.p12Pass = p12Pass
        }
    }
}
