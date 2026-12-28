public import JSON

extension Ably.Control {
    public enum RuleResponse: Hashable, Sendable, JSON.Coded {
        indirect case httpRuleResponse(Ably.Control.HttpRuleResponse)
        indirect case iftttRuleResponse(Ably.Control.IftttRuleResponse)
        indirect case zapierRuleResponse(Ably.Control.ZapierRuleResponse)
        indirect case cloudflareWorkerRuleResponse(Ably.Control.CloudflareWorkerRuleResponse)
        indirect case azureFunctionRuleResponse(Ably.Control.AzureFunctionRuleResponse)
        indirect case googleCloudFunctionRuleResponse(Ably.Control.GoogleCloudFunctionRuleResponse)
        indirect case awsLambdaRuleResponse(Ably.Control.AwsLambdaRuleResponse)
        indirect case awsKinesisRuleResponse(Ably.Control.AwsKinesisRuleResponse)
        indirect case awsSqsRuleResponse(Ably.Control.AwsSqsRuleResponse)
        indirect case beforePublishAwsLambdaRuleResponse(Ably.Control.BeforePublishAwsLambdaRuleResponse)
        indirect case beforePublishWebhookRuleResponse(Ably.Control.BeforePublishWebhookRuleResponse)
        indirect case amqpRuleResponse(Ably.Control.AmqpRuleResponse)
        indirect case amqpExternalRuleResponse(Ably.Control.AmqpExternalRuleResponse)
        indirect case kafkaRuleResponse(Ably.Control.KafkaRuleResponse)
        indirect case pulsarRuleResponse(Ably.Control.PulsarRuleResponse)
        indirect case ingressPostgresOutboxRuleResponse(Ably.Control.IngressPostgresOutboxRuleResponse)
        indirect case ingressMongodbChangestreamRuleResponse(Ably.Control.IngressMongodbChangestreamRuleResponse)
        indirect case hiveTextModelOnlyRuleResponse(Ably.Control.HiveTextModelOnlyRuleResponse)
        indirect case hiveDashboardRuleResponse(Ably.Control.HiveDashboardRuleResponse)
        indirect case bodyguardTextModerationRuleResponse(Ably.Control.BodyguardTextModerationRuleResponse)
        indirect case tisaneTextModerationRuleResponse(Ably.Control.TisaneTextModerationRuleResponse)
        indirect case azureTextModerationRuleResponse(Ably.Control.AzureTextModerationRuleResponse)
        indirect case unsupportedRuleResponse(Ably.Control.UnsupportedRuleResponse)
        case other(JSON)
    }
}

extension Ably.Control.RuleResponse {
    public static var coder: Ably.Control.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["ruleType"] == .string("hive/text-model-only") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .hiveTextModelOnlyRuleResponse(try Ably.Control.HiveTextModelOnlyRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("bodyguard/text-moderation") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .bodyguardTextModerationRuleResponse(try Ably.Control.BodyguardTextModerationRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("tisane/text-moderation") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .tisaneTextModerationRuleResponse(try Ably.Control.TisaneTextModerationRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("azure/text-moderation") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .azureTextModerationRuleResponse(try Ably.Control.AzureTextModerationRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("aws/lambda/before-publish") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .beforePublishAwsLambdaRuleResponse(try Ably.Control.BeforePublishAwsLambdaRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("http/before-publish") && json["invocationMode"] == .string("BEFORE_PUBLISH") {
                    return .beforePublishWebhookRuleResponse(try Ably.Control.BeforePublishWebhookRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("hive/dashboard") && json["invocationMode"] == .string("AFTER_PUBLISH") {
                    return .hiveDashboardRuleResponse(try Ably.Control.HiveDashboardRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("http") { return .httpRuleResponse(try Ably.Control.HttpRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/ifttt") { return .iftttRuleResponse(try Ably.Control.IftttRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/zapier") { return .zapierRuleResponse(try Ably.Control.ZapierRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/cloudflare-worker") {
                    return .cloudflareWorkerRuleResponse(try Ably.Control.CloudflareWorkerRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("http/azure-function") { return .azureFunctionRuleResponse(try Ably.Control.AzureFunctionRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("http/google-cloud-function") {
                    return .googleCloudFunctionRuleResponse(try Ably.Control.GoogleCloudFunctionRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("aws/lambda") { return .awsLambdaRuleResponse(try Ably.Control.AwsLambdaRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("aws/kinesis") { return .awsKinesisRuleResponse(try Ably.Control.AwsKinesisRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("aws/sqs") { return .awsSqsRuleResponse(try Ably.Control.AwsSqsRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("amqp") { return .amqpRuleResponse(try Ably.Control.AmqpRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("amqp/external") { return .amqpExternalRuleResponse(try Ably.Control.AmqpExternalRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("kafka") { return .kafkaRuleResponse(try Ably.Control.KafkaRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("pulsar") { return .pulsarRuleResponse(try Ably.Control.PulsarRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("unsupported") { return .unsupportedRuleResponse(try Ably.Control.UnsupportedRuleResponse.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("ingress-postgres-outbox") {
                    return .ingressPostgresOutboxRuleResponse(try Ably.Control.IngressPostgresOutboxRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["ruleType"] == .string("ingress/mongodb") {
                    return .ingressMongodbChangestreamRuleResponse(try Ably.Control.IngressMongodbChangestreamRuleResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .httpRuleResponse(let value): try Ably.Control.HttpRuleResponse.coder.json(value)
                case .iftttRuleResponse(let value): try Ably.Control.IftttRuleResponse.coder.json(value)
                case .zapierRuleResponse(let value): try Ably.Control.ZapierRuleResponse.coder.json(value)
                case .cloudflareWorkerRuleResponse(let value): try Ably.Control.CloudflareWorkerRuleResponse.coder.json(value)
                case .azureFunctionRuleResponse(let value): try Ably.Control.AzureFunctionRuleResponse.coder.json(value)
                case .googleCloudFunctionRuleResponse(let value): try Ably.Control.GoogleCloudFunctionRuleResponse.coder.json(value)
                case .awsLambdaRuleResponse(let value): try Ably.Control.AwsLambdaRuleResponse.coder.json(value)
                case .awsKinesisRuleResponse(let value): try Ably.Control.AwsKinesisRuleResponse.coder.json(value)
                case .awsSqsRuleResponse(let value): try Ably.Control.AwsSqsRuleResponse.coder.json(value)
                case .beforePublishAwsLambdaRuleResponse(let value): try Ably.Control.BeforePublishAwsLambdaRuleResponse.coder.json(value)
                case .beforePublishWebhookRuleResponse(let value): try Ably.Control.BeforePublishWebhookRuleResponse.coder.json(value)
                case .amqpRuleResponse(let value): try Ably.Control.AmqpRuleResponse.coder.json(value)
                case .amqpExternalRuleResponse(let value): try Ably.Control.AmqpExternalRuleResponse.coder.json(value)
                case .kafkaRuleResponse(let value): try Ably.Control.KafkaRuleResponse.coder.json(value)
                case .pulsarRuleResponse(let value): try Ably.Control.PulsarRuleResponse.coder.json(value)
                case .ingressPostgresOutboxRuleResponse(let value): try Ably.Control.IngressPostgresOutboxRuleResponse.coder.json(value)
                case .ingressMongodbChangestreamRuleResponse(let value): try Ably.Control.IngressMongodbChangestreamRuleResponse.coder.json(value)
                case .hiveTextModelOnlyRuleResponse(let value): try Ably.Control.HiveTextModelOnlyRuleResponse.coder.json(value)
                case .hiveDashboardRuleResponse(let value): try Ably.Control.HiveDashboardRuleResponse.coder.json(value)
                case .bodyguardTextModerationRuleResponse(let value): try Ably.Control.BodyguardTextModerationRuleResponse.coder.json(value)
                case .tisaneTextModerationRuleResponse(let value): try Ably.Control.TisaneTextModerationRuleResponse.coder.json(value)
                case .azureTextModerationRuleResponse(let value): try Ably.Control.AzureTextModerationRuleResponse.coder.json(value)
                case .unsupportedRuleResponse(let value): try Ably.Control.UnsupportedRuleResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
