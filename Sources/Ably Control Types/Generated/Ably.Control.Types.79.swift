import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsAccessKeysResponse: Hashable, Sendable, JSON.Coded {
        @Named("authenticationMode")
        public var authenticationMode: String?
        @Named("accessKeyId")
        public var accessKeyId: String?

        public init(authenticationMode: String? = nil, accessKeyId: String? = nil) {
            self.authenticationMode = authenticationMode
            self.accessKeyId = accessKeyId
        }
    }
}
