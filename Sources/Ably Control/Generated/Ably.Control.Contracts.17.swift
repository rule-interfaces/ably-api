public import Ably_Control_Types

extension Ably.Control.Path.Account {
    public struct Apps: Sendable {
        package let contract: AblyControlContracts.API
        package let accountId: String
    }
}

extension Ably.Control.Path.Account {
    public var apps: Ably.Control.Path.Account.Apps { .init(contract: contract, accountId: accountId) }
}

extension Ably.Control.Path.Account.Apps {
    public func list() async throws(Ably.Control.Failure) -> [Ably.Control.AppResponse] { try await self.contract.accounts.apps.list(accountId: self.accountId) }

    public func create(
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
    ) async throws(Ably.Control.Failure) -> Ably.Control.AppResponse {
        try await self.contract.accounts.apps.create(
            accountId: self.accountId,
            AblyControlContracts.API.Accounts.Apps.Request.Create(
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
}
