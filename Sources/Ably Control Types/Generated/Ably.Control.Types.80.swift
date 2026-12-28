import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsAssumeRole: Hashable, Sendable, JSON.Coded {
        @Named("assumeRoleArn")
        public var assumeRoleArn: String
        @Named("authenticationMode")
        public var authenticationMode: String?

        public init(assumeRoleArn: String, authenticationMode: String? = nil) {
            self.assumeRoleArn = assumeRoleArn
            self.authenticationMode = authenticationMode
        }
    }
}
