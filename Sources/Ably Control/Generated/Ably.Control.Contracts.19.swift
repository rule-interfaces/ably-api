public import Ably_Control_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Ably.Control.Path {
    public struct App: Sendable {
        package let contract: AblyControlContracts.API
        package let appId: String
    }
}

extension Ably.Control.Path {
    public func app(_ appId: String) -> Ably.Control.Path.App { .init(contract: contract, appId: appId) }
}

extension Ably.Control.Path.App {
    public func update(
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
    ) async throws(Ably.Control.Failure) -> Ably.Control.AppResponse {
        try await self.contract.apps.update(
            appId: self.appId,
            AblyControlContracts.API.Apps.Request.Update(
                name: name,
                status: status,
                tlsOnly: tlsOnly,
                fcmKey: fcmKey,
                fcmServiceAccount: fcmServiceAccount,
                fcmProjectId: fcmProjectId,
                apnsCertificate: apnsCertificate,
                apnsPrivateKey: apnsPrivateKey,
                apnsUseSandboxEndpoint: apnsUseSandboxEndpoint,
                apnsAuthType: apnsAuthType,
                apnsSigningKey: apnsSigningKey,
                apnsSigningKeyId: apnsSigningKeyId,
                apnsIssuerKey: apnsIssuerKey,
                apnsTopicHeader: apnsTopicHeader
            )
        )
    }

    public func delete() async throws(Ably.Control.Failure) { try await self.contract.apps.delete(appId: self.appId) }

    public func pkcs12(p12File: HTTP.Body.Multipart.File, p12Pass: String) async throws(Ably.Control.Failure) -> Ably.Control.AppResponse {
        try await self.contract.apps.pkcs12(appId: self.appId, AblyControlContracts.API.Apps.Request.Pkcs12(p12File: p12File, p12Pass: p12Pass))
    }
}
