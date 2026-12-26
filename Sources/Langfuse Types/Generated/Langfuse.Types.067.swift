public import JSON

extension Langfuse {
    public enum CreateScoresResponse: Hashable, Sendable, JSON.Coded {
        indirect case createScoreBatchResults(Langfuse.CreateScoreBatchResults)
        indirect case createScoreBatchResponse(Langfuse.CreateScoreBatchResponse)
        case other(JSON)
    }
}

extension Langfuse.CreateScoresResponse {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["message"] == .string("Accepted") { return .createScoreBatchResponse(try Langfuse.CreateScoreBatchResponse.coder.parse(json: json)) }
                if json.isObject && Langfuse.has(json, ["accepted", "rejected", "errors"]) { return .createScoreBatchResults(try Langfuse.CreateScoreBatchResults.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createScoreBatchResults(let value): try Langfuse.CreateScoreBatchResults.coder.json(value)
                case .createScoreBatchResponse(let value): try Langfuse.CreateScoreBatchResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
