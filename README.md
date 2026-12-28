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
