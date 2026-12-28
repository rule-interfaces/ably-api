public import JSON

extension Ably.Control {
    public enum RulePost: Hashable, Sendable, JSON.Coded {
        indirect case httpRulePost(Ably.Control.HttpRulePost)
        indirect case iftttRulePost(Ably.Control.IftttRulePost)
        indirect case zapierRulePost(Ably.Control.ZapierRulePost)
        indirect case cloudflareWorkerRulePost(Ably.Control.CloudflareWorkerRulePost)
        indirect case azureFunctionRulePost(Ably.Control.AzureFunctionRulePost)
        indirect case googleCloudFunctionRulePost(Ably.Control.GoogleCloudFunctionRulePost)
        indirect case awsLambdaRulePost(Ably.Control.AwsLambdaRulePost)
        indirect case awsKinesisRulePost(Ably.Control.AwsKinesisRulePost)
        indirect case awsSqsRulePost(Ably.Control.AwsSqsRulePost)
        indirect case beforePublishAwsLambdaRulePost(Ably.Control.BeforePublishAwsLambdaRulePost)
        indirect case beforePublishWebhookRulePost(Ably.Control.BeforePublishWebhookRulePost)
        indirect case amqpRulePost(Ably.Control.AmqpRulePost)
        indirect case amqpExternalRulePost(Ably.Control.AmqpExternalRulePost)
        indirect case kafkaRulePost(Ably.Control.KafkaRulePost)
        indirect case pulsarRulePost(Ably.Control.PulsarRulePost)
        indirect case ingressPostgresOutboxRulePost(Ably.Control.IngressPostgresOutboxRulePost)
        indirect case ingressMongodbChangestreamRulePost(Ably.Control.IngressMongodbChangestreamRulePost)
        indirect case hiveTextModelOnlyRulePost(Ably.Control.HiveTextModelOnlyRulePost)
        indirect case hiveDashboardRulePost(Ably.Control.HiveDashboardRulePost)
        indirect case bodyguardTextModerationRulePost(Ably.Control.BodyguardTextModerationRulePost)
        indirect case tisaneTextModerationRulePost(Ably.Control.TisaneTextModerationRulePost)
        indirect case azureTextModerationRulePost(Ably.Control.AzureTextModerationRulePost)
        case other(JSON)
    }
}

extension Ably.Control.RulePost {
    public static var coder: Ably.Control.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["ruleType"] == .string("aws/lambda/before-publish") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .beforePublishAwsLambdaRulePost(try Ably.Control.BeforePublishAwsLambdaRulePost.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("http/before-publish") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .beforePublishWebhookRulePost(try Ably.Control.BeforePublishWebhookRulePost.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("hive/text-model-only") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .hiveTextModelOnlyRulePost(try Ably.Control.HiveTextModelOnlyRulePost.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("bodyguard/text-moderation") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .bodyguardTextModerationRulePost(try Ably.Control.BodyguardTextModerationRulePost.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("tisane/text-moderation") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .tisaneTextModerationRulePost(try Ably.Control.TisaneTextModerationRulePost.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("azure/text-moderation") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .azureTextModerationRulePost(try Ably.Control.AzureTextModerationRulePost.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("hive/dashboard") && json["invocationMode"] == .string("AFTER_PUBLISH") {
                    return .hiveDashboardRulePost(try Ably.Control.HiveDashboardRulePost.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("http") { return .httpRulePost(try Ably.Control.HttpRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/ifttt") { return .iftttRulePost(try Ably.Control.IftttRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/zapier") { return .zapierRulePost(try Ably.Control.ZapierRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/cloudflare-worker") { return .cloudflareWorkerRulePost(try Ably.Control.CloudflareWorkerRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/azure-function") { return .azureFunctionRulePost(try Ably.Control.AzureFunctionRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/google-cloud-function") {
                    return .googleCloudFunctionRulePost(try Ably.Control.GoogleCloudFunctionRulePost.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("aws/lambda") { return .awsLambdaRulePost(try Ably.Control.AwsLambdaRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("aws/kinesis") { return .awsKinesisRulePost(try Ably.Control.AwsKinesisRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("aws/sqs") { return .awsSqsRulePost(try Ably.Control.AwsSqsRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("amqp") { return .amqpRulePost(try Ably.Control.AmqpRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("amqp/external") { return .amqpExternalRulePost(try Ably.Control.AmqpExternalRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("kafka") { return .kafkaRulePost(try Ably.Control.KafkaRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("pulsar") { return .pulsarRulePost(try Ably.Control.PulsarRulePost.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("ingress-postgres-outbox") {
                    return .ingressPostgresOutboxRulePost(try Ably.Control.IngressPostgresOutboxRulePost.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("ingress/mongodb") {
                    return .ingressMongodbChangestreamRulePost(try Ably.Control.IngressMongodbChangestreamRulePost.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .httpRulePost(let value): try Ably.Control.HttpRulePost.coder.json(value)
                case .iftttRulePost(let value): try Ably.Control.IftttRulePost.coder.json(value)
                case .zapierRulePost(let value): try Ably.Control.ZapierRulePost.coder.json(value)
                case .cloudflareWorkerRulePost(let value): try Ably.Control.CloudflareWorkerRulePost.coder.json(value)
                case .azureFunctionRulePost(let value): try Ably.Control.AzureFunctionRulePost.coder.json(value)
                case .googleCloudFunctionRulePost(let value): try Ably.Control.GoogleCloudFunctionRulePost.coder.json(value)
                case .awsLambdaRulePost(let value): try Ably.Control.AwsLambdaRulePost.coder.json(value)
                case .awsKinesisRulePost(let value): try Ably.Control.AwsKinesisRulePost.coder.json(value)
                case .awsSqsRulePost(let value): try Ably.Control.AwsSqsRulePost.coder.json(value)
                case .beforePublishAwsLambdaRulePost(let value): try Ably.Control.BeforePublishAwsLambdaRulePost.coder.json(value)
                case .beforePublishWebhookRulePost(let value): try Ably.Control.BeforePublishWebhookRulePost.coder.json(value)
                case .amqpRulePost(let value): try Ably.Control.AmqpRulePost.coder.json(value)
                case .amqpExternalRulePost(let value): try Ably.Control.AmqpExternalRulePost.coder.json(value)
                case .kafkaRulePost(let value): try Ably.Control.KafkaRulePost.coder.json(value)
                case .pulsarRulePost(let value): try Ably.Control.PulsarRulePost.coder.json(value)
                case .ingressPostgresOutboxRulePost(let value): try Ably.Control.IngressPostgresOutboxRulePost.coder.json(value)
                case .ingressMongodbChangestreamRulePost(let value): try Ably.Control.IngressMongodbChangestreamRulePost.coder.json(value)
                case .hiveTextModelOnlyRulePost(let value): try Ably.Control.HiveTextModelOnlyRulePost.coder.json(value)
                case .hiveDashboardRulePost(let value): try Ably.Control.HiveDashboardRulePost.coder.json(value)
                case .bodyguardTextModerationRulePost(let value): try Ably.Control.BodyguardTextModerationRulePost.coder.json(value)
                case .tisaneTextModerationRulePost(let value): try Ably.Control.TisaneTextModerationRulePost.coder.json(value)
                case .azureTextModerationRulePost(let value): try Ably.Control.AzureTextModerationRulePost.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
