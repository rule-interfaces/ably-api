# Notice

`control-v1.yaml`, `chat.yaml` and `liveobjects.yaml` in this folder are Ably's descriptions of its Control, Chat and
LiveObjects REST APIs, copied from https://github.com/ably/docs, where they stand in the
folder `static/open-specs` on `main` under the same names. The weekly update (`.github/workflows/update.yml`) copies
`chat.yaml` and `liveobjects.yaml` again, from the addresses in `source.json`, so the history of each file says when
its copy was made. `control-v1.yaml` is not copied by it: it was copied on 28 December 2026 at commit `a43551ed1`
(committed 20 July 2026).

They are licensed under the Apache License 2.0, whose text stands in `LICENSE` beside them as it stands in that
repository, with its `COPYRIGHT` file beside it; the update stops when either text changes. This package is not affiliated with Ably.

`chat.yaml` and `liveobjects.yaml` are unchanged. `control-v1.yaml` is changed in one way: the continuation lines of
forty lines of quoted examples and one flow mapping are indented, because a YAML reader that follows the standard
refuses them as they were. No value changed.

## Parts

| Namespace | Address | Files |
|---|---|---|
| `Ably` | `main.realtime.ably.net` | `liveobjects`, `chat` |
| `Ably.Control` | `control.ably.net/v1` | `control-v1` |

## Corrections

The generator reads the descriptions with the corrections of the profiles.

| Correction | Source |
|---|---|
| the paths `/apps/{id}…` and `/accounts/{id}/stats` name their parameter `app_id` and `account_id`, as the other paths of the file do | the same file |
| `/channels/{channelName}/object/{objectId}` names its first parameter `channelId`, as the other object path does | `liveobjects.yaml` |
| the reply of the two object reads lists the full forms first, so that a full object is not read as a compact one | the required `objectId` of the full forms |
| `LiveMapCompact` tries an object id before a map | the required `objectId` of `ObjectIdValue` |
| `ingress/mongodb` rules require `ruleType` | the discriminator `ruleType` of `rule_patch` and `rule_response` |
| `Authorization` and `Accept` are left out of the calls: the client sets the credential, and only JSON is read | the descriptions |
| `created` and `modified` of the rules and `timestamp` of a chat message are whole numbers | their examples |
