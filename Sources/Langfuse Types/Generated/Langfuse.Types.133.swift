public import JSON

extension Langfuse {
    public enum ChatMessageWithPlaceholders: Hashable, Sendable, JSON.Coded {
        indirect case chatMessage(Langfuse.ChatMessage)
        indirect case placeholderMessage(Langfuse.PlaceholderMessage)
        case other(JSON)
    }
}

extension Langfuse.ChatMessageWithPlaceholders {
    public static var coder: Langfuse.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Langfuse.has(json, ["role", "content"]) { return .chatMessage(try Langfuse.ChatMessage.coder.parse(json: json)) }
                if json.isObject && Langfuse.has(json, ["name"]) { return .placeholderMessage(try Langfuse.PlaceholderMessage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatMessage(let value): try Langfuse.ChatMessage.coder.json(value)
                case .placeholderMessage(let value): try Langfuse.PlaceholderMessage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
