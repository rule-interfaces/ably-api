public import JSON

extension Ably {
    public enum OperationRequest: Hashable, Sendable, JSON.Coded {
        indirect case operation(Ably.Operation)
        indirect case list([Ably.Operation])
        case other(JSON)
    }
}

extension Ably.OperationRequest {
    public static var coder: Ably.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .operation(try Ably.Operation.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Ably.Operation.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .operation(let value): try Ably.Operation.coder.json(value)
                case .list(let value): try JSON.Array(Ably.Operation.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
