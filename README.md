# ably-api

An unofficial interface for the Ably API. Not affiliated with or endorsed by Ably.

Ably's Control, Chat and LiveObjects REST APIs in Swift

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/ably-api", branch: "main")`
- `.product(name: "Ably", package: "ably-api")`
- `.product(name: "Ably Control", package: "ably-api")`
- `.product(name: "Ably HTTP Client", package: "ably-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Ably Test Support", package: "ably-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Ably` (library)
- `Ably Control` (library)
- `Ably HTTP Client` (library)
- `Ably Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Ably

- `Ably.API` (typealias)
- `Ably.Path` (struct)
- `Ably.Path.Channel` (struct)
- `Ably.Path.Channel.Object` (struct)
- `Ably.Path.Channel.ObjectStep` (struct)
- `Ably.Path.Channels` (struct)
- `Ably.Path.Chat` (struct)
- `Ably.Path.ChatStep` (struct)
- `Ably.Path.ChatStep.Room` (struct)
- `Ably.Path.ChatStep.Room.Message` (struct)
- `Ably.Path.ChatStep.Room.Message.ClientReactions` (struct)
- `Ably.Path.ChatStep.Room.Message.Reactions` (struct)
- `Ably.Path.ChatStep.Room.Messages` (struct)
- `Ably.Path.ChatStep.Room.Occupancy` (struct)
- `Ably.Path.ChatStep.Rooms` (struct)
- `AblyContracts` (enum)
- `AblyContracts.API` (struct)
- `AblyContracts.API.Channels` (struct)
- `AblyContracts.API.Channels.Interface` (protocol)
- `AblyContracts.API.Channels.Object` (struct)
- `AblyContracts.API.Channels.Object.Interface` (protocol)
- `AblyContracts.API.Channels.Object.Reply` (enum)
- `AblyContracts.API.Channels.Object.Reply.GetChannelIdObjectId` (enum)
- `AblyContracts.API.Channels.Object.Reply.GetChannelIdObjectId.LiveMapCompact` (enum)
- `AblyContracts.API.Channels.Object.Reply.GetChannelIdQuery` (enum)
- `AblyContracts.API.Channels.Object.Reply.GetChannelIdQuery.LiveMapCompact` (enum)
- `AblyContracts.API.Channels.Object.Request` (enum)
- `AblyContracts.API.Channels.Object.Request.GetChannelIdObjectIdQuery` (struct)
- `AblyContracts.API.Channels.Object.Request.GetChannelIdQuery` (struct)
- `AblyContracts.API.Chat` (struct)
- `AblyContracts.API.Chat.Interface` (protocol)
- `AblyContracts.API.Chat.Rooms` (struct)
- `AblyContracts.API.Chat.Rooms.Interface` (protocol)
- `AblyContracts.API.Chat.Rooms.Messages` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.ClientReactions` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Interface` (protocol)
- `AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request` (enum)
- `AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetHeaders` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetHeaders.Values` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Request.GetQuery` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Interface` (protocol)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Interface` (protocol)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply` (enum)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply.Create` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Reply.Delete` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Request` (enum)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.Create.TypeValue` (enum)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateHeaders` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateHeaders.Values` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.CreateQuery` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteHeaders` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteHeaders.Values` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reactions.Request.DeleteQuery.TypeValue` (enum)
- `AblyContracts.API.Chat.Rooms.Messages.Reply` (enum)
- `AblyContracts.API.Chat.Rooms.Messages.Reply.ListHeaders` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Reply.ListHeaders.Values` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request` (enum)
- `AblyContracts.API.Chat.Rooms.Messages.Request.Create` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.CreateHeaders` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.CreateHeaders.Values` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.CreateQuery` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.Delete` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.DeleteHeaders` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.DeleteHeaders.Values` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.DeleteQuery` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.GetHeaders` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.GetHeaders.Values` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.GetQuery` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.ListHeaders` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.ListHeaders.Values` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.ListQuery.OrderBy` (enum)
- `AblyContracts.API.Chat.Rooms.Messages.Request.Replace` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.Replace.Message` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceHeaders` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceHeaders.Values` (struct)
- `AblyContracts.API.Chat.Rooms.Messages.Request.ReplaceQuery` (struct)
- `AblyContracts.API.Chat.Rooms.Occupancy` (struct)
- `AblyContracts.API.Chat.Rooms.Occupancy.Interface` (protocol)
- `AblyContracts.API.Chat.Rooms.Occupancy.Reply` (enum)
- `AblyContracts.API.Chat.Rooms.Occupancy.Reply.Get` (struct)
- `AblyContracts.API.Chat.Rooms.Occupancy.Request` (enum)
- `AblyContracts.API.Chat.Rooms.Occupancy.Request.GetHeaders` (struct)
- `AblyContracts.API.Chat.Rooms.Occupancy.Request.GetHeaders.Values` (struct)
- `AblyContracts.API.Chat.Rooms.Occupancy.Request.GetQuery` (struct)
- `AblyContracts.API.Interface` (protocol)

### Ably_Access

- `Ably` (enum)
- `Ably.Control` (enum)
- `Ably.Control.Failure` (typealias)
- `Ably.Control.Token` (struct)
- `Ably.Failure` (enum)
- `Ably.Failure.Refusal` (struct)
- `Ably.Failure.Refusal.Body` (typealias)
- `Ably.Failure.Refusal.Buffer` (typealias)
- `Ably.Failure.Refusal.Failure` (typealias)
- `Ably.Failure.Refusal.Input` (typealias)
- `Ably.Failure.Refusal.Output` (typealias)
- `Ably.Key` (struct)
- `Ably.Token` (struct)

### Ably_Control

- `Ably.Control.API` (typealias)
- `Ably.Control.Path` (struct)
- `Ably.Control.Path.Account` (struct)
- `Ably.Control.Path.Account.Apps` (struct)
- `Ably.Control.Path.Account.Stats` (struct)
- `Ably.Control.Path.Accounts` (struct)
- `Ably.Control.Path.App` (struct)
- `Ably.Control.Path.App.Key` (struct)
- `Ably.Control.Path.App.Keys` (struct)
- `Ably.Control.Path.App.Namespace` (struct)
- `Ably.Control.Path.App.Namespaces` (struct)
- `Ably.Control.Path.App.Queue` (struct)
- `Ably.Control.Path.App.Queues` (struct)
- `Ably.Control.Path.App.Rule` (struct)
- `Ably.Control.Path.App.Rules` (struct)
- `Ably.Control.Path.App.Stats` (struct)
- `Ably.Control.Path.Apps` (struct)
- `Ably.Control.Path.Me` (struct)
- `AblyControlContracts` (enum)
- `AblyControlContracts.API` (struct)
- `AblyControlContracts.API.Accounts` (struct)
- `AblyControlContracts.API.Accounts.Apps` (struct)
- `AblyControlContracts.API.Accounts.Apps.Interface` (protocol)
- `AblyControlContracts.API.Accounts.Apps.Request` (enum)
- `AblyControlContracts.API.Accounts.Apps.Request.Create` (struct)
- `AblyControlContracts.API.Accounts.Apps.Request.Create.ApnsAuthType` (enum)
- `AblyControlContracts.API.Accounts.Interface` (protocol)
- `AblyControlContracts.API.Accounts.Stats` (struct)
- `AblyControlContracts.API.Accounts.Stats.Interface` (protocol)
- `AblyControlContracts.API.Accounts.Stats.Request` (enum)
- `AblyControlContracts.API.Accounts.Stats.Request.ListQuery` (struct)
- `AblyControlContracts.API.Accounts.Stats.Request.ListQuery.Direction` (enum)
- `AblyControlContracts.API.Accounts.Stats.Request.ListQuery.Unit` (enum)
- `AblyControlContracts.API.Apps` (struct)
- `AblyControlContracts.API.Apps.Interface` (protocol)
- `AblyControlContracts.API.Apps.Keys` (struct)
- `AblyControlContracts.API.Apps.Keys.Interface` (protocol)
- `AblyControlContracts.API.Apps.Keys.Request` (enum)
- `AblyControlContracts.API.Apps.Keys.Request.Create` (struct)
- `AblyControlContracts.API.Apps.Keys.Request.Update` (struct)
- `AblyControlContracts.API.Apps.Namespaces` (struct)
- `AblyControlContracts.API.Apps.Namespaces.Interface` (protocol)
- `AblyControlContracts.API.Apps.Namespaces.Request` (enum)
- `AblyControlContracts.API.Apps.Namespaces.Request.Create` (struct)
- `AblyControlContracts.API.Apps.Namespaces.Request.Update` (struct)
- `AblyControlContracts.API.Apps.Queues` (struct)
- `AblyControlContracts.API.Apps.Queues.Interface` (protocol)
- `AblyControlContracts.API.Apps.Queues.Request` (enum)
- `AblyControlContracts.API.Apps.Queues.Request.Create` (struct)
- `AblyControlContracts.API.Apps.Request` (enum)
- `AblyControlContracts.API.Apps.Request.Pkcs12` (struct)
- `AblyControlContracts.API.Apps.Request.Pkcs12.Values` (struct)
- `AblyControlContracts.API.Apps.Request.Update` (struct)
- `AblyControlContracts.API.Apps.Request.Update.ApnsAuthType` (enum)
- `AblyControlContracts.API.Apps.Rules` (struct)
- `AblyControlContracts.API.Apps.Rules.Interface` (protocol)
- `AblyControlContracts.API.Apps.Stats` (struct)
- `AblyControlContracts.API.Apps.Stats.Interface` (protocol)
- `AblyControlContracts.API.Apps.Stats.Request` (enum)
- `AblyControlContracts.API.Apps.Stats.Request.ListQuery` (struct)
- `AblyControlContracts.API.Apps.Stats.Request.ListQuery.Direction` (enum)
- `AblyControlContracts.API.Apps.Stats.Request.ListQuery.Unit` (enum)
- `AblyControlContracts.API.Interface` (protocol)
- `AblyControlContracts.API.Me` (struct)
- `AblyControlContracts.API.Me.Interface` (protocol)

### Ably_Control_Types

- `Ably.Control.AccountStatsResponse` (struct)
- `Ably.Control.Alternatives` (struct)
- `Ably.Control.Alternatives.Buffer` (typealias)
- `Ably.Control.Alternatives.Failure` (typealias)
- `Ably.Control.Alternatives.Input` (typealias)
- `Ably.Control.AmqpExternalRulePatch` (struct)
- `Ably.Control.AmqpExternalRulePatch.RuleType` (enum)
- `Ably.Control.AmqpExternalRulePatch.Target` (struct)
- `Ably.Control.AmqpExternalRulePatch.Target.Headers` (struct)
- `Ably.Control.AmqpExternalRulePost` (struct)
- `Ably.Control.AmqpExternalRulePost.RuleType` (enum)
- `Ably.Control.AmqpExternalRulePost.Target` (struct)
- `Ably.Control.AmqpExternalRulePost.Target.Headers` (struct)
- `Ably.Control.AmqpExternalRuleResponse` (struct)
- `Ably.Control.AmqpExternalRuleResponse.RuleType` (enum)
- `Ably.Control.AmqpExternalRuleResponse.Target` (struct)
- `Ably.Control.AmqpExternalRuleResponse.Target.Headers` (struct)
- `Ably.Control.AmqpRulePatch` (struct)
- `Ably.Control.AmqpRulePatch.RuleType` (enum)
- `Ably.Control.AmqpRulePatch.Target` (struct)
- `Ably.Control.AmqpRulePatch.Target.Headers` (struct)
- `Ably.Control.AmqpRulePost` (struct)
- `Ably.Control.AmqpRulePost.RuleType` (enum)
- `Ably.Control.AmqpRulePost.Target` (struct)
- `Ably.Control.AmqpRulePost.Target.Headers` (struct)
- `Ably.Control.AmqpRuleResponse` (struct)
- `Ably.Control.AmqpRuleResponse.RuleType` (enum)
- `Ably.Control.AmqpRuleResponse.Target` (struct)
- `Ably.Control.AmqpRuleResponse.Target.Headers` (struct)
- `Ably.Control.AppResponse` (struct)
- `Ably.Control.AppResponse.ApnsAuthType` (enum)
- `Ably.Control.AppStatsResponse` (struct)
- `Ably.Control.AwsAccessKeys` (struct)
- `Ably.Control.AwsAccessKeysResponse` (struct)
- `Ably.Control.AwsAssumeRole` (struct)
- `Ably.Control.AwsKinesisRulePatch` (struct)
- `Ably.Control.AwsKinesisRulePatch.RuleType` (enum)
- `Ably.Control.AwsKinesisRulePatch.Target` (struct)
- `Ably.Control.AwsKinesisRulePatch.Target.Authentication` (enum)
- `Ably.Control.AwsKinesisRulePost` (struct)
- `Ably.Control.AwsKinesisRulePost.RuleType` (enum)
- `Ably.Control.AwsKinesisRulePost.Target` (struct)
- `Ably.Control.AwsKinesisRulePost.Target.Authentication` (enum)
- `Ably.Control.AwsKinesisRuleResponse` (struct)
- `Ably.Control.AwsKinesisRuleResponse.RuleType` (enum)
- `Ably.Control.AwsKinesisRuleResponse.Target` (struct)
- `Ably.Control.AwsKinesisRuleResponse.Target.Authentication` (enum)
- `Ably.Control.AwsLambdaRulePatch` (struct)
- `Ably.Control.AwsLambdaRulePatch.RuleType` (enum)
- `Ably.Control.AwsLambdaRulePatch.Target` (struct)
- `Ably.Control.AwsLambdaRulePatch.Target.Authentication` (enum)
- `Ably.Control.AwsLambdaRulePost` (struct)
- `Ably.Control.AwsLambdaRulePost.RuleType` (enum)
- `Ably.Control.AwsLambdaRulePost.Target` (struct)
- `Ably.Control.AwsLambdaRulePost.Target.Authentication` (enum)
- `Ably.Control.AwsLambdaRuleResponse` (struct)
- `Ably.Control.AwsLambdaRuleResponse.RuleType` (enum)
- `Ably.Control.AwsLambdaRuleResponse.Target` (struct)
- `Ably.Control.AwsLambdaRuleResponse.Target.Authentication` (enum)
- `Ably.Control.AwsSqsRulePatch` (struct)
- `Ably.Control.AwsSqsRulePatch.RuleType` (enum)
- `Ably.Control.AwsSqsRulePatch.Target` (struct)
- `Ably.Control.AwsSqsRulePatch.Target.Authentication` (enum)
- `Ably.Control.AwsSqsRulePost` (struct)
- `Ably.Control.AwsSqsRulePost.RuleType` (enum)
- `Ably.Control.AwsSqsRulePost.Target` (struct)
- `Ably.Control.AwsSqsRulePost.Target.Authentication` (enum)
- `Ably.Control.AwsSqsRuleResponse` (struct)
- `Ably.Control.AwsSqsRuleResponse.RuleType` (enum)
- `Ably.Control.AwsSqsRuleResponse.Target` (struct)
- `Ably.Control.AwsSqsRuleResponse.Target.Authentication` (enum)
- `Ably.Control.AzureFunctionRulePatch` (struct)
- `Ably.Control.AzureFunctionRulePatch.RuleType` (enum)
- `Ably.Control.AzureFunctionRulePatch.Target` (struct)
- `Ably.Control.AzureFunctionRulePatch.Target.Headers` (struct)
- `Ably.Control.AzureFunctionRulePost` (struct)
- `Ably.Control.AzureFunctionRulePost.RuleType` (enum)
- `Ably.Control.AzureFunctionRulePost.Target` (struct)
- `Ably.Control.AzureFunctionRulePost.Target.Headers` (struct)
- `Ably.Control.AzureFunctionRuleResponse` (struct)
- `Ably.Control.AzureFunctionRuleResponse.RuleType` (enum)
- `Ably.Control.AzureFunctionRuleResponse.Target` (struct)
- `Ably.Control.AzureFunctionRuleResponse.Target.Headers` (struct)
- `Ably.Control.AzureTextModerationRulePatch` (struct)
- `Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig` (struct)
- `Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.AzureTextModerationRulePatch.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.AzureTextModerationRulePatch.InvocationMode` (enum)
- `Ably.Control.AzureTextModerationRulePatch.RuleType` (enum)
- `Ably.Control.AzureTextModerationRulePatch.Target` (struct)
- `Ably.Control.AzureTextModerationRulePost` (struct)
- `Ably.Control.AzureTextModerationRulePost.BeforePublishConfig` (struct)
- `Ably.Control.AzureTextModerationRulePost.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.AzureTextModerationRulePost.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.AzureTextModerationRulePost.InvocationMode` (enum)
- `Ably.Control.AzureTextModerationRulePost.RuleType` (enum)
- `Ably.Control.AzureTextModerationRulePost.Target` (struct)
- `Ably.Control.AzureTextModerationRuleResponse` (struct)
- `Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig` (struct)
- `Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.AzureTextModerationRuleResponse.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.AzureTextModerationRuleResponse.InvocationMode` (enum)
- `Ably.Control.AzureTextModerationRuleResponse.RuleType` (enum)
- `Ably.Control.AzureTextModerationRuleResponse.Target` (struct)
- `Ably.Control.BeforePublishAwsLambdaRulePatch` (struct)
- `Ably.Control.BeforePublishAwsLambdaRulePatch.BeforePublishConfig` (struct)
- `Ably.Control.BeforePublishAwsLambdaRulePatch.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.BeforePublishAwsLambdaRulePatch.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.BeforePublishAwsLambdaRulePatch.RuleType` (enum)
- `Ably.Control.BeforePublishAwsLambdaRulePatch.Target` (struct)
- `Ably.Control.BeforePublishAwsLambdaRulePatch.Target.Authentication` (enum)
- `Ably.Control.BeforePublishAwsLambdaRulePost` (struct)
- `Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig` (struct)
- `Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.BeforePublishAwsLambdaRulePost.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.BeforePublishAwsLambdaRulePost.InvocationMode` (enum)
- `Ably.Control.BeforePublishAwsLambdaRulePost.RuleType` (enum)
- `Ably.Control.BeforePublishAwsLambdaRulePost.Target` (struct)
- `Ably.Control.BeforePublishAwsLambdaRulePost.Target.Authentication` (enum)
- `Ably.Control.BeforePublishAwsLambdaRuleResponse` (struct)
- `Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig` (struct)
- `Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.BeforePublishAwsLambdaRuleResponse.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.BeforePublishAwsLambdaRuleResponse.InvocationMode` (enum)
- `Ably.Control.BeforePublishAwsLambdaRuleResponse.RuleType` (enum)
- `Ably.Control.BeforePublishAwsLambdaRuleResponse.Target` (struct)
- `Ably.Control.BeforePublishAwsLambdaRuleResponse.Target.Authentication` (enum)
- `Ably.Control.BeforePublishWebhookRulePatch` (struct)
- `Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig` (struct)
- `Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.BeforePublishWebhookRulePatch.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.BeforePublishWebhookRulePatch.RuleType` (enum)
- `Ably.Control.BeforePublishWebhookRulePatch.Target` (struct)
- `Ably.Control.BeforePublishWebhookRulePatch.Target.Headers` (struct)
- `Ably.Control.BeforePublishWebhookRulePost` (struct)
- `Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig` (struct)
- `Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.BeforePublishWebhookRulePost.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.BeforePublishWebhookRulePost.InvocationMode` (enum)
- `Ably.Control.BeforePublishWebhookRulePost.RuleType` (enum)
- `Ably.Control.BeforePublishWebhookRulePost.Target` (struct)
- `Ably.Control.BeforePublishWebhookRulePost.Target.Headers` (struct)
- `Ably.Control.BeforePublishWebhookRuleResponse` (struct)
- `Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig` (struct)
- `Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.BeforePublishWebhookRuleResponse.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.BeforePublishWebhookRuleResponse.InvocationMode` (enum)
- `Ably.Control.BeforePublishWebhookRuleResponse.RuleType` (enum)
- `Ably.Control.BeforePublishWebhookRuleResponse.Target` (struct)
- `Ably.Control.BeforePublishWebhookRuleResponse.Target.Headers` (struct)
- `Ably.Control.BodyguardTextModerationRulePatch` (struct)
- `Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig` (struct)
- `Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.BodyguardTextModerationRulePatch.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.BodyguardTextModerationRulePatch.InvocationMode` (enum)
- `Ably.Control.BodyguardTextModerationRulePatch.RuleType` (enum)
- `Ably.Control.BodyguardTextModerationRulePatch.Target` (struct)
- `Ably.Control.BodyguardTextModerationRulePost` (struct)
- `Ably.Control.BodyguardTextModerationRulePost.BeforePublishConfig` (struct)
- `Ably.Control.BodyguardTextModerationRulePost.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.BodyguardTextModerationRulePost.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.BodyguardTextModerationRulePost.InvocationMode` (enum)
- `Ably.Control.BodyguardTextModerationRulePost.RuleType` (enum)
- `Ably.Control.BodyguardTextModerationRulePost.Target` (struct)
- `Ably.Control.BodyguardTextModerationRuleResponse` (struct)
- `Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig` (struct)
- `Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.BodyguardTextModerationRuleResponse.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.BodyguardTextModerationRuleResponse.InvocationMode` (enum)
- `Ably.Control.BodyguardTextModerationRuleResponse.RuleType` (enum)
- `Ably.Control.BodyguardTextModerationRuleResponse.Target` (struct)
- `Ably.Control.CloudflareWorkerRulePatch` (struct)
- `Ably.Control.CloudflareWorkerRulePatch.RuleType` (enum)
- `Ably.Control.CloudflareWorkerRulePatch.Target` (struct)
- `Ably.Control.CloudflareWorkerRulePatch.Target.Headers` (struct)
- `Ably.Control.CloudflareWorkerRulePost` (struct)
- `Ably.Control.CloudflareWorkerRulePost.RuleType` (enum)
- `Ably.Control.CloudflareWorkerRulePost.Target` (struct)
- `Ably.Control.CloudflareWorkerRulePost.Target.Headers` (struct)
- `Ably.Control.CloudflareWorkerRuleResponse` (struct)
- `Ably.Control.CloudflareWorkerRuleResponse.RuleType` (enum)
- `Ably.Control.CloudflareWorkerRuleResponse.Target` (struct)
- `Ably.Control.CloudflareWorkerRuleResponse.Target.Headers` (struct)
- `Ably.Control.GoogleCloudFunctionRulePatch` (struct)
- `Ably.Control.GoogleCloudFunctionRulePatch.RuleType` (enum)
- `Ably.Control.GoogleCloudFunctionRulePatch.Target` (struct)
- `Ably.Control.GoogleCloudFunctionRulePatch.Target.Headers` (struct)
- `Ably.Control.GoogleCloudFunctionRulePost` (struct)
- `Ably.Control.GoogleCloudFunctionRulePost.RuleType` (enum)
- `Ably.Control.GoogleCloudFunctionRulePost.Target` (struct)
- `Ably.Control.GoogleCloudFunctionRulePost.Target.Headers` (struct)
- `Ably.Control.GoogleCloudFunctionRuleResponse` (struct)
- `Ably.Control.GoogleCloudFunctionRuleResponse.RuleType` (enum)
- `Ably.Control.GoogleCloudFunctionRuleResponse.Target` (struct)
- `Ably.Control.GoogleCloudFunctionRuleResponse.Target.Headers` (struct)
- `Ably.Control.HiveDashboardRulePatch` (struct)
- `Ably.Control.HiveDashboardRulePatch.RuleType` (enum)
- `Ably.Control.HiveDashboardRulePatch.Target` (struct)
- `Ably.Control.HiveDashboardRulePost` (struct)
- `Ably.Control.HiveDashboardRulePost.InvocationMode` (enum)
- `Ably.Control.HiveDashboardRulePost.RuleType` (enum)
- `Ably.Control.HiveDashboardRulePost.Target` (struct)
- `Ably.Control.HiveDashboardRuleResponse` (struct)
- `Ably.Control.HiveDashboardRuleResponse.InvocationMode` (enum)
- `Ably.Control.HiveDashboardRuleResponse.RuleType` (enum)
- `Ably.Control.HiveDashboardRuleResponse.Target` (struct)
- `Ably.Control.HiveTextModelOnlyRulePatch` (struct)
- `Ably.Control.HiveTextModelOnlyRulePatch.BeforePublishConfig` (struct)
- `Ably.Control.HiveTextModelOnlyRulePatch.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.HiveTextModelOnlyRulePatch.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.HiveTextModelOnlyRulePatch.InvocationMode` (enum)
- `Ably.Control.HiveTextModelOnlyRulePatch.RuleType` (enum)
- `Ably.Control.HiveTextModelOnlyRulePatch.Target` (struct)
- `Ably.Control.HiveTextModelOnlyRulePost` (struct)
- `Ably.Control.HiveTextModelOnlyRulePost.BeforePublishConfig` (struct)
- `Ably.Control.HiveTextModelOnlyRulePost.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.HiveTextModelOnlyRulePost.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.HiveTextModelOnlyRulePost.InvocationMode` (enum)
- `Ably.Control.HiveTextModelOnlyRulePost.RuleType` (enum)
- `Ably.Control.HiveTextModelOnlyRulePost.Target` (struct)
- `Ably.Control.HiveTextModelOnlyRuleResponse` (struct)
- `Ably.Control.HiveTextModelOnlyRuleResponse.BeforePublishConfig` (struct)
- `Ably.Control.HiveTextModelOnlyRuleResponse.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.HiveTextModelOnlyRuleResponse.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.HiveTextModelOnlyRuleResponse.InvocationMode` (enum)
- `Ably.Control.HiveTextModelOnlyRuleResponse.RuleType` (enum)
- `Ably.Control.HiveTextModelOnlyRuleResponse.Target` (struct)
- `Ably.Control.HttpRulePatch` (struct)
- `Ably.Control.HttpRulePatch.RuleType` (enum)
- `Ably.Control.HttpRulePatch.Target` (struct)
- `Ably.Control.HttpRulePatch.Target.Headers` (struct)
- `Ably.Control.HttpRulePost` (struct)
- `Ably.Control.HttpRulePost.RuleType` (enum)
- `Ably.Control.HttpRulePost.Target` (struct)
- `Ably.Control.HttpRulePost.Target.Headers` (struct)
- `Ably.Control.HttpRuleResponse` (struct)
- `Ably.Control.HttpRuleResponse.RuleType` (enum)
- `Ably.Control.HttpRuleResponse.Target` (struct)
- `Ably.Control.HttpRuleResponse.Target.Headers` (struct)
- `Ably.Control.IftttRulePatch` (struct)
- `Ably.Control.IftttRulePatch.RuleType` (enum)
- `Ably.Control.IftttRulePatch.Target` (struct)
- `Ably.Control.IftttRulePost` (struct)
- `Ably.Control.IftttRulePost.RuleType` (enum)
- `Ably.Control.IftttRulePost.Target` (struct)
- `Ably.Control.IftttRuleResponse` (struct)
- `Ably.Control.IftttRuleResponse.RuleType` (enum)
- `Ably.Control.IftttRuleResponse.Target` (struct)
- `Ably.Control.IngressMongodbChangestreamRulePatch` (struct)
- `Ably.Control.IngressMongodbChangestreamRulePatch.RuleType` (enum)
- `Ably.Control.IngressMongodbChangestreamRulePatch.Target` (struct)
- `Ably.Control.IngressMongodbChangestreamRulePatch.Target.FullDocument` (enum)
- `Ably.Control.IngressMongodbChangestreamRulePatch.Target.FullDocumentBeforeChange` (enum)
- `Ably.Control.IngressMongodbChangestreamRulePatch.Target.PrimarySite` (enum)
- `Ably.Control.IngressMongodbChangestreamRulePost` (struct)
- `Ably.Control.IngressMongodbChangestreamRulePost.RuleType` (enum)
- `Ably.Control.IngressMongodbChangestreamRulePost.Target` (struct)
- `Ably.Control.IngressMongodbChangestreamRulePost.Target.FullDocument` (enum)
- `Ably.Control.IngressMongodbChangestreamRulePost.Target.FullDocumentBeforeChange` (enum)
- `Ably.Control.IngressMongodbChangestreamRulePost.Target.PrimarySite` (enum)
- `Ably.Control.IngressMongodbChangestreamRuleResponse` (struct)
- `Ably.Control.IngressMongodbChangestreamRuleResponse.RuleType` (enum)
- `Ably.Control.IngressMongodbChangestreamRuleResponse.Target` (struct)
- `Ably.Control.IngressMongodbChangestreamRuleResponse.Target.FullDocument` (enum)
- `Ably.Control.IngressMongodbChangestreamRuleResponse.Target.FullDocumentBeforeChange` (enum)
- `Ably.Control.IngressMongodbChangestreamRuleResponse.Target.PrimarySite` (enum)
- `Ably.Control.IngressPostgresOutboxRulePatch` (struct)
- `Ably.Control.IngressPostgresOutboxRulePatch.RuleType` (enum)
- `Ably.Control.IngressPostgresOutboxRulePatch.Target` (struct)
- `Ably.Control.IngressPostgresOutboxRulePatch.Target.SslMode` (enum)
- `Ably.Control.IngressPostgresOutboxRulePost` (struct)
- `Ably.Control.IngressPostgresOutboxRulePost.RuleType` (enum)
- `Ably.Control.IngressPostgresOutboxRulePost.Target` (struct)
- `Ably.Control.IngressPostgresOutboxRulePost.Target.SslMode` (enum)
- `Ably.Control.IngressPostgresOutboxRuleResponse` (struct)
- `Ably.Control.IngressPostgresOutboxRuleResponse.RuleType` (enum)
- `Ably.Control.IngressPostgresOutboxRuleResponse.Target` (struct)
- `Ably.Control.IngressPostgresOutboxRuleResponse.Target.SslMode` (enum)
- `Ably.Control.KafkaRulePatch` (struct)
- `Ably.Control.KafkaRulePatch.RuleType` (enum)
- `Ably.Control.KafkaRulePatch.Target` (struct)
- `Ably.Control.KafkaRulePatch.Target.Auth` (struct)
- `Ably.Control.KafkaRulePatch.Target.Auth.Sasl` (struct)
- `Ably.Control.KafkaRulePatch.Target.Auth.Sasl.Mechanism` (enum)
- `Ably.Control.KafkaRulePost` (struct)
- `Ably.Control.KafkaRulePost.RuleType` (enum)
- `Ably.Control.KafkaRulePost.Target` (struct)
- `Ably.Control.KafkaRulePost.Target.Auth` (struct)
- `Ably.Control.KafkaRulePost.Target.Auth.Sasl` (struct)
- `Ably.Control.KafkaRulePost.Target.Auth.Sasl.Mechanism` (enum)
- `Ably.Control.KafkaRuleResponse` (struct)
- `Ably.Control.KafkaRuleResponse.RuleType` (enum)
- `Ably.Control.KafkaRuleResponse.Target` (struct)
- `Ably.Control.KafkaRuleResponse.Target.Auth` (struct)
- `Ably.Control.KafkaRuleResponse.Target.Auth.Sasl` (struct)
- `Ably.Control.KafkaRuleResponse.Target.Auth.Sasl.Mechanism` (enum)
- `Ably.Control.KeyResponse` (struct)
- `Ably.Control.Me` (struct)
- `Ably.Control.Me.Account` (struct)
- `Ably.Control.Me.Token` (struct)
- `Ably.Control.Me.User` (struct)
- `Ably.Control.NamespaceResponse` (struct)
- `Ably.Control.PulsarRulePatch` (struct)
- `Ably.Control.PulsarRulePatch.RuleType` (enum)
- `Ably.Control.PulsarRulePatch.Target` (struct)
- `Ably.Control.PulsarRulePost` (struct)
- `Ably.Control.PulsarRulePost.RuleType` (enum)
- `Ably.Control.PulsarRulePost.Target` (struct)
- `Ably.Control.PulsarRuleResponse` (struct)
- `Ably.Control.PulsarRuleResponse.RuleType` (enum)
- `Ably.Control.PulsarRuleResponse.Target` (struct)
- `Ably.Control.PulsarTokenAuth` (struct)
- `Ably.Control.PulsarTokenAuth.AuthenticationMode` (enum)
- `Ably.Control.QueueResponse` (struct)
- `Ably.Control.QueueResponse.Amqp` (struct)
- `Ably.Control.QueueResponse.Messages` (struct)
- `Ably.Control.QueueResponse.Stats` (struct)
- `Ably.Control.QueueResponse.Stomp` (struct)
- `Ably.Control.RulePatch` (enum)
- `Ably.Control.RulePost` (enum)
- `Ably.Control.RuleResponse` (enum)
- `Ably.Control.RuleSource` (struct)
- `Ably.Control.RuleSourcePatch` (struct)
- `Ably.Control.TisaneTextModerationRulePatch` (struct)
- `Ably.Control.TisaneTextModerationRulePatch.BeforePublishConfig` (struct)
- `Ably.Control.TisaneTextModerationRulePatch.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.TisaneTextModerationRulePatch.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.TisaneTextModerationRulePatch.InvocationMode` (enum)
- `Ably.Control.TisaneTextModerationRulePatch.RuleType` (enum)
- `Ably.Control.TisaneTextModerationRulePatch.Target` (struct)
- `Ably.Control.TisaneTextModerationRulePost` (struct)
- `Ably.Control.TisaneTextModerationRulePost.BeforePublishConfig` (struct)
- `Ably.Control.TisaneTextModerationRulePost.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.TisaneTextModerationRulePost.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.TisaneTextModerationRulePost.InvocationMode` (enum)
- `Ably.Control.TisaneTextModerationRulePost.RuleType` (enum)
- `Ably.Control.TisaneTextModerationRulePost.Target` (struct)
- `Ably.Control.TisaneTextModerationRuleResponse` (struct)
- `Ably.Control.TisaneTextModerationRuleResponse.BeforePublishConfig` (struct)
- `Ably.Control.TisaneTextModerationRuleResponse.BeforePublishConfig.FailedAction` (enum)
- `Ably.Control.TisaneTextModerationRuleResponse.BeforePublishConfig.TooManyRequestsAction` (enum)
- `Ably.Control.TisaneTextModerationRuleResponse.InvocationMode` (enum)
- `Ably.Control.TisaneTextModerationRuleResponse.RuleType` (enum)
- `Ably.Control.TisaneTextModerationRuleResponse.Target` (struct)
- `Ably.Control.UnsupportedRuleResponse` (struct)
- `Ably.Control.UnsupportedRuleResponse.RuleType` (enum)
- `Ably.Control.UnsupportedRuleResponse.Target` (struct)
- `Ably.Control.ZapierRulePatch` (struct)
- `Ably.Control.ZapierRulePatch.RuleType` (enum)
- `Ably.Control.ZapierRulePatch.Target` (struct)
- `Ably.Control.ZapierRulePatch.Target.Headers` (struct)
- `Ably.Control.ZapierRulePost` (struct)
- `Ably.Control.ZapierRulePost.RuleType` (enum)
- `Ably.Control.ZapierRulePost.Target` (struct)
- `Ably.Control.ZapierRulePost.Target.Headers` (struct)
- `Ably.Control.ZapierRuleResponse` (struct)
- `Ably.Control.ZapierRuleResponse.RuleType` (enum)
- `Ably.Control.ZapierRuleResponse.Target` (struct)
- `Ably.Control.ZapierRuleResponse.Target.Headers` (struct)

### Ably_Test_Support

- `AblyContracts.API.Laws` (enum)
- `AblyControlContracts.API.Laws` (enum)

### Ably_Types

- `Ably.Alternatives` (struct)
- `Ably.Alternatives.Buffer` (typealias)
- `Ably.Alternatives.Failure` (typealias)
- `Ably.Alternatives.Input` (typealias)
- `Ably.BooleanValue` (struct)
- `Ably.BytesValue` (struct)
- `Ably.CounterCreateData` (struct)
- `Ably.CounterIncData` (struct)
- `Ably.LiveCounter` (struct)
- `Ably.LiveCounterObjectV2` (struct)
- `Ably.LiveMapEntryV2` (struct)
- `Ably.LiveMapEntryV2.Data` (enum)
- `Ably.LiveMapObjectV2` (struct)
- `Ably.LiveMapV2` (struct)
- `Ably.MapCreateData` (struct)
- `Ably.MapCreateData.Entries` (struct)
- `Ably.MapRemoveData` (struct)
- `Ably.MapSetData` (struct)
- `Ably.Message` (struct)
- `Ably.Message.Action` (enum)
- `Ably.Message.Version` (struct)
- `Ably.MessageReactions` (struct)
- `Ably.NumberValue` (struct)
- `Ably.ObjectIdValue` (struct)
- `Ably.Operation` (enum)
- `Ably.OperationCounterCreate` (struct)
- `Ably.OperationCounterInc` (struct)
- `Ably.OperationMapCreate` (struct)
- `Ably.OperationMapRemove` (struct)
- `Ably.OperationMapSet` (struct)
- `Ably.OperationRequest` (enum)
- `Ably.PrimitiveValue` (enum)
- `Ably.PublishResponse` (struct)
- `Ably.StringValue` (struct)
- `Ably.SummaryClientIdCounts` (struct)
- `Ably.SummaryClientIdList` (struct)

## Operations

### `AblyContracts.API.Channels.Object`

- `get(channelId:_:)`: `GET /channels/{channelId}/object`
- `publish(channelId:_:)`: `POST /channels/{channelId}/object`
- `get(channelId:objectId:_:)`: `GET /channels/{channelId}/object/{objectId}`

### `AblyContracts.API.Chat.Rooms.Messages`

- `list(version:roomName:_:_:)`: `GET /chat/{version}/rooms/{roomName}/messages`
- `create(version:roomName:_:_:_:)`: `POST /chat/{version}/rooms/{roomName}/messages`
- `get(version:roomName:serial:_:_:)`: `GET /chat/{version}/rooms/{roomName}/messages/{serial}`
- `replace(version:roomName:serial:_:_:_:)`: `PUT /chat/{version}/rooms/{roomName}/messages/{serial}`
- `delete(version:roomName:serial:_:_:_:)`: `POST /chat/{version}/rooms/{roomName}/messages/{serial}/delete`

### `AblyContracts.API.Chat.Rooms.Messages.ClientReactions`

- `get(version:roomName:serial:_:_:)`: `GET /chat/{version}/rooms/{roomName}/messages/{serial}/client-reactions`

### `AblyContracts.API.Chat.Rooms.Messages.Reactions`

- `create(version:roomName:serial:_:_:_:)`: `POST /chat/{version}/rooms/{roomName}/messages/{serial}/reactions`
- `delete(version:roomName:serial:_:_:)`: `DELETE /chat/{version}/rooms/{roomName}/messages/{serial}/reactions`

### `AblyContracts.API.Chat.Rooms.Occupancy`

- `get(version:roomName:_:_:)`: `GET /chat/{version}/rooms/{roomName}/occupancy`

### `AblyControlContracts.API.Accounts.Apps`

- `list(accountId:)`: `GET /v1/accounts/{accountId}/apps`
- `create(accountId:_:)`: `POST /v1/accounts/{accountId}/apps`

### `AblyControlContracts.API.Accounts.Stats`

- `list(accountId:_:)`: `GET /v1/accounts/{accountId}/stats`

### `AblyControlContracts.API.Apps`

- `update(appId:_:)`: `PATCH /v1/apps/{appId}`
- `delete(appId:)`: `DELETE /v1/apps/{appId}`
- `pkcs12(appId:_:)`: `POST /v1/apps/{appId}/pkcs12`

### `AblyControlContracts.API.Apps.Keys`

- `list(appId:)`: `GET /v1/apps/{appId}/keys`
- `create(appId:_:)`: `POST /v1/apps/{appId}/keys`
- `update(appId:keyId:_:)`: `PATCH /v1/apps/{appId}/keys/{keyId}`
- `revoke(appId:keyId:)`: `POST /v1/apps/{appId}/keys/{keyId}/revoke`

### `AblyControlContracts.API.Apps.Namespaces`

- `list(appId:)`: `GET /v1/apps/{appId}/namespaces`
- `create(appId:_:)`: `POST /v1/apps/{appId}/namespaces`
- `update(appId:namespaceId:_:)`: `PATCH /v1/apps/{appId}/namespaces/{namespaceId}`
- `delete(appId:namespaceId:)`: `DELETE /v1/apps/{appId}/namespaces/{namespaceId}`

### `AblyControlContracts.API.Apps.Queues`

- `list(appId:)`: `GET /v1/apps/{appId}/queues`
- `create(appId:_:)`: `POST /v1/apps/{appId}/queues`
- `delete(appId:queueId:)`: `DELETE /v1/apps/{appId}/queues/{queueId}`

### `AblyControlContracts.API.Apps.Rules`

- `list(appId:)`: `GET /v1/apps/{appId}/rules`
- `create(appId:_:)`: `POST /v1/apps/{appId}/rules`
- `get(appId:ruleId:)`: `GET /v1/apps/{appId}/rules/{ruleId}`
- `update(appId:ruleId:_:)`: `PATCH /v1/apps/{appId}/rules/{ruleId}`
- `delete(appId:ruleId:)`: `DELETE /v1/apps/{appId}/rules/{ruleId}`

### `AblyControlContracts.API.Apps.Stats`

- `list(appId:_:)`: `GET /v1/apps/{appId}/stats`

### `AblyControlContracts.API.Me`

- `get()`: `GET /v1/me`

## Laws

- `Ably.API.Laws.reads(_:)`
- `Ably.Control.API.Laws.reads(_:)`

## Left out

- The main REST API: publishing, history, presence, channel status, tokens and push notifications.
- The replies in MessagePack that the Chat description offers; the package reads JSON.
- The compact view of a map that holds itself: an inner map is given as a JSON value.
- Ably's fallback hosts. A call goes to the one address the client has.
- Signing a token request, which is made with your key on your side.

## Notice

The descriptions in `Tests/Fixtures` are Ably's, under the Apache License 2.0, which stands beside them, and keep that
licence. Our AGPL and commercial licence cover only what we add. This package is independent of Ably and not
affiliated with it.
