public import JSON

extension Langfuse {
    public enum CreateScoresRequest: Hashable, Sendable, JSON.Coded {
        indirect case createScoreRequest(Langfuse.CreateScoreRequest)
        indirect case list([Langfuse.CreateScoreRequest])
        case other(JSON)
    }
}

extension Langfuse.CreateScoresRequest {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Langfuse.has(json, ["name", "value"]) { return .createScoreRequest(try Langfuse.CreateScoreRequest.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Langfuse.CreateScoreRequest.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createScoreRequest(let value): try Langfuse.CreateScoreRequest.coder.json(value)
                case .list(let value): try JSON.Array(Langfuse.CreateScoreRequest.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
