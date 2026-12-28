import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsLambdaRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AwsLambdaRuleResponse.RuleType
        @Named("requestMode")
        public var requestMode: String
        public var source: Ably.Control.RuleSource
        public var target: Ably.Control.AwsLambdaRuleResponse.Target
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
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.AwsLambdaRuleResponse.Target,
            id: String? = nil,
            appId: String? = nil,
            version: String? = nil,
            status: String? = nil,
            created: Int64? = nil,
            modified: Int64? = nil,
            links: JSON? = nil
        ) {
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.id = id
            self.appId = appId
            self.version = version
            self.status = status
            self.created = created
            self.modified = modified
            self.links = links
            self.ruleType = .awsLambda
        }

        private init(
            ruleType: Ably.Control.AwsLambdaRuleResponse.RuleType,
            requestMode: String,
            source: Ably.Control.RuleSource,
            target: Ably.Control.AwsLambdaRuleResponse.Target,
            id: String?,
            appId: String?,
            version: String?,
            status: String?,
            created: Int64?,
            modified: Int64?,
            links: JSON?
        ) {
            self.ruleType = ruleType
            self.requestMode = requestMode
            self.source = source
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

extension Ably.Control.AwsLambdaRuleResponse.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AwsLambdaRuleResponse.Target.Authentication {
    public static var coder: Ably.Control.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["authenticationMode"] == .string("assumeRole") { return .awsAssumeRole(try Ably.Control.AwsAssumeRole.coder.parse(json: json)) }
                if json.isObject && json["authenticationMode"] == .string("credentials") { return .awsAccessKeysResponse(try Ably.Control.AwsAccessKeysResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsAccessKeysResponse(let value): try Ably.Control.AwsAccessKeysResponse.coder.json(value)
                case .awsAssumeRole(let value): try Ably.Control.AwsAssumeRole.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Ably.Control.AwsLambdaRuleResponse.Target {
    public enum Authentication: Hashable, Sendable, JSON.Coded {
        indirect case awsAccessKeysResponse(Ably.Control.AwsAccessKeysResponse)
        indirect case awsAssumeRole(Ably.Control.AwsAssumeRole)
        case other(JSON)
    }
}

extension Ably.Control.AwsLambdaRuleResponse {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsLambda = "aws/lambda"
    }
}

extension Ably.Control.AwsLambdaRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var region: String
        @Named("functionName")
        public var functionName: String
        public var authentication: Ably.Control.AwsLambdaRuleResponse.Target.Authentication
        public var enveloped: Bool?
        public var format: String?

        public init(region: String, functionName: String, authentication: Ably.Control.AwsLambdaRuleResponse.Target.Authentication, enveloped: Bool? = nil, format: String? = nil) {
            self.region = region
            self.functionName = functionName
            self.authentication = authentication
            self.enveloped = enveloped
            self.format = format
        }
    }
}
