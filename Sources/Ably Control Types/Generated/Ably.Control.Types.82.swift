import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsAccessKeys: Hashable, Sendable, JSON.Coded {
        @Named("accessKeyId")
        public var accessKeyId: String
        @Named("secretAccessKey")
        public var secretAccessKey: String
        @Named("authenticationMode")
        public var authenticationMode: String?

        public init(accessKeyId: String, secretAccessKey: String, authenticationMode: String? = nil) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.authenticationMode = authenticationMode
        }
    }
}
