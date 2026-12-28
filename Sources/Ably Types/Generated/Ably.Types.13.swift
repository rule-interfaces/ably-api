public import JSON
public import JSON_Macros

extension Ably {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMapEntryV2: Hashable, Sendable, JSON.Coded {
        public var data: Ably.LiveMapEntryV2.Data

        public init(data: Ably.LiveMapEntryV2.Data) {
            self.data = data
        }
    }
}

extension Ably.LiveMapEntryV2.Data {
    public static var coder: Ably.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Ably.has(json, ["objectId", "map"]) { return .liveMapObjectV2(try Ably.LiveMapObjectV2.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["objectId", "counter"]) { return .liveCounterObjectV2(try Ably.LiveCounterObjectV2.coder.parse(json: json)) }
                if json.isObject { return .primitiveValue(try Ably.PrimitiveValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .primitiveValue(let value): try Ably.PrimitiveValue.coder.json(value)
                case .liveMapObjectV2(let value): try Ably.LiveMapObjectV2.coder.json(value)
                case .liveCounterObjectV2(let value): try Ably.LiveCounterObjectV2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Ably.LiveMapEntryV2 {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case primitiveValue(Ably.PrimitiveValue)
        indirect case liveMapObjectV2(Ably.LiveMapObjectV2)
        indirect case liveCounterObjectV2(Ably.LiveCounterObjectV2)
        case other(JSON)
    }
}
