public import JSON

extension Ably {
    public enum Operation: Hashable, Sendable, JSON.Coded {
        indirect case operationMapSet(Ably.OperationMapSet)
        indirect case operationMapRemove(Ably.OperationMapRemove)
        indirect case operationMapCreate(Ably.OperationMapCreate)
        indirect case operationCounterCreate(Ably.OperationCounterCreate)
        indirect case operationCounterInc(Ably.OperationCounterInc)
        case other(JSON)
    }
}

extension Ably.Operation {
    public static var coder: Ably.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Ably.has(json, ["mapSet"]) { return .operationMapSet(try Ably.OperationMapSet.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["mapRemove"]) { return .operationMapRemove(try Ably.OperationMapRemove.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["mapCreate"]) { return .operationMapCreate(try Ably.OperationMapCreate.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["counterCreate"]) { return .operationCounterCreate(try Ably.OperationCounterCreate.coder.parse(json: json)) }
                if json.isObject && Ably.has(json, ["counterInc"]) { return .operationCounterInc(try Ably.OperationCounterInc.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .operationMapSet(let value): try Ably.OperationMapSet.coder.json(value)
                case .operationMapRemove(let value): try Ably.OperationMapRemove.coder.json(value)
                case .operationMapCreate(let value): try Ably.OperationMapCreate.coder.json(value)
                case .operationCounterCreate(let value): try Ably.OperationCounterCreate.coder.json(value)
                case .operationCounterInc(let value): try Ably.OperationCounterInc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
