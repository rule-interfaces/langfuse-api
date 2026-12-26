public import JSON

extension Langfuse {
    public enum EvaluatorChatPromptInput: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Langfuse.EvaluatorChatMessage])
        case other(JSON)
    }
}

extension Langfuse.EvaluatorChatPromptInput {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Langfuse.EvaluatorChatMessage.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Langfuse.EvaluatorChatMessage.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
