import Coder_Macros
public import JSON
public import JSON_Macros

extension Ably.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsKinesisRulePatch: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Ably.Control.AwsKinesisRulePatch.RuleType
        public var status: String?
        @Named("requestMode")
        public var requestMode: String?
        public var source: Ably.Control.RuleSourcePatch?
        public var target: Ably.Control.AwsKinesisRulePatch.Target?

        public init(status: String? = nil, requestMode: String? = nil, source: Ably.Control.RuleSourcePatch? = nil, target: Ably.Control.AwsKinesisRulePatch.Target? = nil) {
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
            self.ruleType = .awsKinesis
        }

        private init(
            ruleType: Ably.Control.AwsKinesisRulePatch.RuleType,
            status: String?,
            requestMode: String?,
            source: Ably.Control.RuleSourcePatch?,
            target: Ably.Control.AwsKinesisRulePatch.Target?
        ) {
            self.ruleType = ruleType
            self.status = status
            self.requestMode = requestMode
            self.source = source
            self.target = target
        }
    }
}

extension Ably.Control.AwsKinesisRulePatch.RuleType {
    public var description: String { rawValue }
}

extension Ably.Control.AwsKinesisRulePatch.Target.Authentication {
    public static var coder: Ably.Control.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["authenticationMode"] == .string("credentials") { return .awsAccessKeys(try Ably.Control.AwsAccessKeys.coder.parse(json: json)) }
                if json.isObject && json["authenticationMode"] == .string("assumeRole") { return .awsAssumeRole(try Ably.Control.AwsAssumeRole.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsAccessKeys(let value): try Ably.Control.AwsAccessKeys.coder.json(value)
                case .awsAssumeRole(let value): try Ably.Control.AwsAssumeRole.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Ably.Control.AwsKinesisRulePatch.Target {
    public enum Authentication: Hashable, Sendable, JSON.Coded {
        indirect case awsAccessKeys(Ably.Control.AwsAccessKeys)
        indirect case awsAssumeRole(Ably.Control.AwsAssumeRole)
        case other(JSON)
    }
}

extension Ably.Control.AwsKinesisRulePatch {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsKinesis = "aws/kinesis"
    }
}

extension Ably.Control.AwsKinesisRulePatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var region: String?
        @Named("streamName")
        public var streamName: String?
        @Named("partitionKey")
        public var partitionKey: String?
        public var authentication: Ably.Control.AwsKinesisRulePatch.Target.Authentication?
        public var enveloped: Bool?
        public var format: String?

        public init(
            region: String? = nil,
            streamName: String? = nil,
            partitionKey: String? = nil,
            authentication: Ably.Control.AwsKinesisRulePatch.Target.Authentication? = nil,
            enveloped: Bool? = nil,
            format: String? = nil
        ) {
            self.region = region
            self.streamName = streamName
            self.partitionKey = partitionKey
            self.authentication = authentication
            self.enveloped = enveloped
            self.format = format
        }
    }
}
