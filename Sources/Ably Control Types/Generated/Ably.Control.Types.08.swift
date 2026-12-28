public import JSON

extension Ably.Control {
    public enum RulePatch: Hashable, Sendable, JSON.Coded {
        indirect case httpRulePatch(Ably.Control.HttpRulePatch)
        indirect case iftttRulePatch(Ably.Control.IftttRulePatch)
        indirect case zapierRulePatch(Ably.Control.ZapierRulePatch)
        indirect case cloudflareWorkerRulePatch(Ably.Control.CloudflareWorkerRulePatch)
        indirect case azureFunctionRulePatch(Ably.Control.AzureFunctionRulePatch)
        indirect case googleCloudFunctionRulePatch(Ably.Control.GoogleCloudFunctionRulePatch)
        indirect case awsLambdaRulePatch(Ably.Control.AwsLambdaRulePatch)
        indirect case awsKinesisRulePatch(Ably.Control.AwsKinesisRulePatch)
        indirect case awsSqsRulePatch(Ably.Control.AwsSqsRulePatch)
        indirect case beforePublishAwsLambdaRulePatch(Ably.Control.BeforePublishAwsLambdaRulePatch)
        indirect case beforePublishWebhookRulePatch(Ably.Control.BeforePublishWebhookRulePatch)
        indirect case amqpRulePatch(Ably.Control.AmqpRulePatch)
        indirect case amqpExternalRulePatch(Ably.Control.AmqpExternalRulePatch)
        indirect case kafkaRulePatch(Ably.Control.KafkaRulePatch)
        indirect case pulsarRulePatch(Ably.Control.PulsarRulePatch)
        indirect case ingressPostgresOutboxRulePatch(Ably.Control.IngressPostgresOutboxRulePatch)
        indirect case ingressMongodbChangestreamRulePatch(Ably.Control.IngressMongodbChangestreamRulePatch)
        indirect case hiveTextModelOnlyRulePatch(Ably.Control.HiveTextModelOnlyRulePatch)
        indirect case hiveDashboardRulePatch(Ably.Control.HiveDashboardRulePatch)
        indirect case bodyguardTextModerationRulePatch(Ably.Control.BodyguardTextModerationRulePatch)
        indirect case tisaneTextModerationRulePatch(Ably.Control.TisaneTextModerationRulePatch)
        indirect case azureTextModerationRulePatch(Ably.Control.AzureTextModerationRulePatch)
        case other(JSON)
    }
}

extension Ably.Control.RulePatch {
    public static var coder: Ably.Control.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["ruleType"] == .string("hive/text-model-only") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .hiveTextModelOnlyRulePatch(try Ably.Control.HiveTextModelOnlyRulePatch.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("bodyguard/text-moderation") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .bodyguardTextModerationRulePatch(try Ably.Control.BodyguardTextModerationRulePatch.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("tisane/text-moderation") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .tisaneTextModerationRulePatch(try Ably.Control.TisaneTextModerationRulePatch.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("azure/text-moderation") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .azureTextModerationRulePatch(try Ably.Control.AzureTextModerationRulePatch.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("ingress-postgres-outbox") {
                    return .ingressPostgresOutboxRulePatch(try Ably.Control.IngressPostgresOutboxRulePatch.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("http") { return .httpRulePatch(try Ably.Control.HttpRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/ifttt") { return .iftttRulePatch(try Ably.Control.IftttRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/zapier") { return .zapierRulePatch(try Ably.Control.ZapierRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/cloudflare-worker") { return .cloudflareWorkerRulePatch(try Ably.Control.CloudflareWorkerRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/azure-function") { return .azureFunctionRulePatch(try Ably.Control.AzureFunctionRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/google-cloud-function") {
                    return .googleCloudFunctionRulePatch(try Ably.Control.GoogleCloudFunctionRulePatch.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("aws/lambda") { return .awsLambdaRulePatch(try Ably.Control.AwsLambdaRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("aws/kinesis") { return .awsKinesisRulePatch(try Ably.Control.AwsKinesisRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("aws/sqs") { return .awsSqsRulePatch(try Ably.Control.AwsSqsRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("aws/lambda/before-publish") {
                    return .beforePublishAwsLambdaRulePatch(try Ably.Control.BeforePublishAwsLambdaRulePatch.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("http/before-publish") {
                    return .beforePublishWebhookRulePatch(try Ably.Control.BeforePublishWebhookRulePatch.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("amqp") { return .amqpRulePatch(try Ably.Control.AmqpRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("amqp/external") { return .amqpExternalRulePatch(try Ably.Control.AmqpExternalRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("kafka") { return .kafkaRulePatch(try Ably.Control.KafkaRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("pulsar") { return .pulsarRulePatch(try Ably.Control.PulsarRulePatch.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("ingress/mongodb") {
                    return .ingressMongodbChangestreamRulePatch(try Ably.Control.IngressMongodbChangestreamRulePatch.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("hive/dashboard") { return .hiveDashboardRulePatch(try Ably.Control.HiveDashboardRulePatch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .httpRulePatch(let value): try Ably.Control.HttpRulePatch.coder.json(value)
                case .iftttRulePatch(let value): try Ably.Control.IftttRulePatch.coder.json(value)
                case .zapierRulePatch(let value): try Ably.Control.ZapierRulePatch.coder.json(value)
                case .cloudflareWorkerRulePatch(let value): try Ably.Control.CloudflareWorkerRulePatch.coder.json(value)
                case .azureFunctionRulePatch(let value): try Ably.Control.AzureFunctionRulePatch.coder.json(value)
                case .googleCloudFunctionRulePatch(let value): try Ably.Control.GoogleCloudFunctionRulePatch.coder.json(value)
                case .awsLambdaRulePatch(let value): try Ably.Control.AwsLambdaRulePatch.coder.json(value)
                case .awsKinesisRulePatch(let value): try Ably.Control.AwsKinesisRulePatch.coder.json(value)
                case .awsSqsRulePatch(let value): try Ably.Control.AwsSqsRulePatch.coder.json(value)
                case .beforePublishAwsLambdaRulePatch(let value): try Ably.Control.BeforePublishAwsLambdaRulePatch.coder.json(value)
                case .beforePublishWebhookRulePatch(let value): try Ably.Control.BeforePublishWebhookRulePatch.coder.json(value)
                case .amqpRulePatch(let value): try Ably.Control.AmqpRulePatch.coder.json(value)
                case .amqpExternalRulePatch(let value): try Ably.Control.AmqpExternalRulePatch.coder.json(value)
                case .kafkaRulePatch(let value): try Ably.Control.KafkaRulePatch.coder.json(value)
                case .pulsarRulePatch(let value): try Ably.Control.PulsarRulePatch.coder.json(value)
                case .ingressPostgresOutboxRulePatch(let value): try Ably.Control.IngressPostgresOutboxRulePatch.coder.json(value)
                case .ingressMongodbChangestreamRulePatch(let value): try Ably.Control.IngressMongodbChangestreamRulePatch.coder.json(value)
                case .hiveTextModelOnlyRulePatch(let value): try Ably.Control.HiveTextModelOnlyRulePatch.coder.json(value)
                case .hiveDashboardRulePatch(let value): try Ably.Control.HiveDashboardRulePatch.coder.json(value)
                case .bodyguardTextModerationRulePatch(let value): try Ably.Control.BodyguardTextModerationRulePatch.coder.json(value)
                case .tisaneTextModerationRulePatch(let value): try Ably.Control.TisaneTextModerationRulePatch.coder.json(value)
                case .azureTextModerationRulePatch(let value): try Ably.Control.AzureTextModerationRulePatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
