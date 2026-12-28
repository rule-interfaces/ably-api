public import JSON

extension Ably {
    public enum PrimitiveValue: Hashable, Sendable, JSON.Coded {
        indirect case objectIdValue(Ably.ObjectIdValue)
        indirect case numberValue(Ably.NumberValue)
        indirect case booleanValue(Ably.BooleanValue)
        indirect case stringValue(Ably.StringValue)
        indirect case bytesValue(Ably.BytesValue)
        case other(JSON)
    }
}

extension Ably.PrimitiveValue {
    public static var coder: Ably.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Ably.has(json, ["objectId"]) { return .objectIdValue(try Ably.ObjectIdValue.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["number"]) { return .numberValue(try Ably.NumberValue.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["boolean"]) { return .booleanValue(try Ably.BooleanValue.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["string"]) { return .stringValue(try Ably.StringValue.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["bytes"]) { return .bytesValue(try Ably.BytesValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .objectIdValue(let value): try Ably.ObjectIdValue.coder.json(value)
                case .numberValue(let value): try Ably.NumberValue.coder.json(value)
                case .booleanValue(let value): try Ably.BooleanValue.coder.json(value)
                case .stringValue(let value): try Ably.StringValue.coder.json(value)
                case .bytesValue(let value): try Ably.BytesValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
